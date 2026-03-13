// Example of a basic Watch Home Screen
@Entry
@Component
struct Index {
  build() {
    Stack() { // Layers elements on top of each other (good for circular backgrounds)
      Column() {
        Text('HEART RATE')
          .fontSize(14)
          .fontColor('#AAAAAA')

        Text('72')
          .fontSize(64)
          .fontWeight(FontWeight.Bold)
          .fontColor(Color.White)

        Text('BPM')
          .fontSize(16)
          .fontColor('#00FF00')
      }
      .width('100%')
      .justifyContent(FlexAlign.Center)
    }
    .width('100%')
    .height('100%')
    .backgroundColor(Color.Black)
  }
}