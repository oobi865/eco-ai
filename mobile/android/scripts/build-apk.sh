#!/bin/bash
export PATH=$JAVA_HOME/bin:$PATH
set -e
# Manual build without Gradle: aapt2 -> javac -> d8 -> zipalign -> apksigner (debug key)
# Requires JAVA_HOME (JDK17) and ANDROID_HOME with platforms/android-34 + build-tools/34.0.0
BT=$ANDROID_HOME/build-tools/34.0.0; AJ=$ANDROID_HOME/platforms/android-34/android.jar
APP=$(cd "$(dirname "$0")/.." && pwd); OUT=$APP/../dist; B=$APP/build-manual; mkdir -p $B $OUT
$BT/aapt2 compile --dir $APP/app/src/main/res -o $B/res.zip
$BT/aapt2 link -o $B/unsigned.apk -I $AJ --manifest $APP/app/src/main/AndroidManifest.xml -A $APP/app/src/main/assets --java $B/gen $B/res.zip
mkdir -p $B/classes
$JAVA_HOME/bin/javac -source 17 -target 17 -cp $AJ -d $B/classes $(find $APP/app/src/main/java $B/gen -name '*.java')
$BT/d8 --lib $AJ --output $B $(find $B/classes -name '*.class')
cd $B && zip -q unsigned.apk classes.dex
$BT/zipalign -f 4 $B/unsigned.apk $B/aligned.apk
[ -f $B/debug.keystore ] || $JAVA_HOME/bin/keytool -genkeypair -keystore $B/debug.keystore -storepass android -keypass android -alias androiddebugkey -keyalg RSA -keysize 2048 -validity 10000 -dname "CN=Android Debug,O=eco.ai,C=SA"
$BT/apksigner sign --ks $B/debug.keystore --ks-pass pass:android --key-pass pass:android --out $OUT/eco.ai-0.1.0.apk $B/aligned.apk
$BT/apksigner verify --verbose $OUT/eco.ai-0.1.0.apk
echo "Built $OUT/eco.ai-0.1.0.apk"
