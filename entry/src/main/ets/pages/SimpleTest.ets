/**
 * 最简单的测试页面
 */
@Entry
@Component
struct SimpleTest {
  build() {
    Column() {
      Text('测试成功')
        .fontSize(50)
        .fontWeight(FontWeight.Bold)
        .fontColor('#FF0000')
    }
    .width('100%')
    .height('100%')
    .justifyContent(FlexAlign.Center)
    .backgroundColor('#FFFFFF')
  }
}
