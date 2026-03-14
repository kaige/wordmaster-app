/**
 * 测试页面
 */
@Entry
@Component
struct TestPage {
  build() {
    Column() {
      Text('Hello WordMaster!')
        .fontSize(30)
        .fontColor('#6C5CE7')
        .margin({ top: 100 })

      Text('应用正常运行')
        .fontSize(20)
        .fontColor('#2D3436')
        .margin({ top: 20 })

      Text('这是一个测试页面')
        .fontSize(16)
        .fontColor('#636E72')
        .margin({ top: 10 })
    }
    .width('100%')
    .height('100%')
    .justifyContent(FlexAlign.Center)
    .backgroundColor('#F5F6FA')
  }
}
