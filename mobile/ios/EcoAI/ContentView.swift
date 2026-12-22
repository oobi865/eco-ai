import SwiftUI
import WebKit
struct ContentView: View {
 var body: some View {
  ZStack {
   LinearGradient(colors:[Color(red:0.92,green:1,blue:0.92),Color(red:0.84,green:0.96,blue:0.89)],startPoint:.top,endPoint:.bottom).ignoresSafeArea()
   VStack(spacing:12){
    Text("🌱").font(.system(size:72))
    Text("eco.ai").font(.largeTitle).bold()
    Text("Smarter AI. Less energy. One ecosystem.")
    Text("e.ai • e.web • e.chat • e.agent").font(.subheadline).foregroundStyle(.secondary)
    Text("Founded by Ahmed A Hakami").font(.footnote).foregroundStyle(.secondary)
   }.padding()
  }
 }
}
