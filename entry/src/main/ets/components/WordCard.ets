import { Word } from '../model/Word';

/**
 * 单词卡片组件
 * 支持翻转动画显示单词详情
 */
@Component
export struct WordCard {
  @Prop word: Word;
  @State isFlipped: boolean = false;
  @State showTranslation: boolean = false;
  onKnow?: (word: Word) => void;
  onDontKnow?: (word: Word) => void;

  build() {
    Column() {
      // 主卡片区域
      Stack() {
        // 正面 - 单词信息
        Column() {
          Row() {
            Text(this.word.emoji)
              .fontSize(48)
              .margin({ right: 16 })

            Column() {
              Text(this.word.word)
                .fontSize(32)
                .fontWeight(FontWeight.Bold)
                .fontColor('#2D3436')

              Text(this.word.pronunciation)
                .fontSize(16)
                .fontColor('#636E72')
                .margin({ top: 4 })
            }
            .alignItems(HorizontalAlign.Start)
          }
          .width('100%')
          .padding({ left: 24, right: 24, top: 32 })
          .alignItems(VerticalAlign.Center)

          Blank()

          // 中文释义
          Column() {
            ForEach(this.word.meanings.slice(0, 3), (meaning: string, index: number) => {
              Text(`${index + 1}. ${meaning}`)
                .fontSize(18)
                .fontColor('#2D3436')
                .margin({ bottom: 8 })
            })
          }
          .width('100%')
          .padding({ left: 24, right: 24, bottom: 16 })

          // 难度指示器
          Row() {
            ForEach([1, 2, 3, 4, 5], (level: number) => {
              Text('⭐')
                .fontSize(16)
                .fontColor(level <= this.word.difficulty ? '#FFD700' : '#E0E0E0')
                .margin({ right: 4 })
            })
          }
          .margin({ bottom: 16 })

          // 点击查看例句
          Text(this.isFlipped ? '返回单词' : '点击查看例句')
            .fontSize(14)
            .fontColor('#6C5CE7')
            .margin({ bottom: 24 })
            .onClick(() => {
              this.isFlipped = !this.isFlipped;
            })
        }
        .width('100%')
        .height('100%')
        .backgroundColor('#FFFFFF')
        .borderRadius(24)
        .shadow({ radius: 16, color: '#1A000000', offsetX: 0, offsetY: 4 })
        .visibility(this.isFlipped ? Visibility.None : Visibility.Visible)
        .animation({
          duration: 300,
          curve: Curve.EaseInOut
        })

        // 背面 - 例句和翻译
        Column() {
          Text('例句')
            .fontSize(20)
            .fontWeight(FontWeight.Bold)
            .fontColor('#2D3436')
            .width('100%')
            .textAlign(TextAlign.Center)
            .margin({ top: 32, bottom: 16 })

          Column() {
            Text(this.word.exampleSentence)
              .fontSize(18)
              .fontColor('#2D3436')
              .lineHeight(28)
              .margin({ bottom: 20 })

            Divider()
              .margin({ bottom: 20 })

            Text(this.showTranslation ? this.word.exampleTranslation : '点击查看翻译')
              .fontSize(16)
              .fontColor(this.showTranslation ? '#636E72' : '#A29BFE')
              .lineHeight(24)
              .onClick(() => {
                this.showTranslation = !this.showTranslation;
              })
          }
          .width('100%')
          .padding({ left: 24, right: 24 })

          Blank()

          Text('返回单词')
            .fontSize(14)
            .fontColor('#6C5CE7')
            .margin({ bottom: 24 })
            .onClick(() => {
              this.isFlipped = !this.isFlipped;
            })
        }
        .width('100%')
        .height('100%')
        .backgroundColor('#F8F9FA')
        .borderRadius(24)
        .shadow({ radius: 16, color: '#1A000000', offsetX: 0, offsetY: 4 })
        .visibility(this.isFlipped ? Visibility.Visible : Visibility.None)
        .animation({
          duration: 300,
          curve: Curve.EaseInOut
        })
      }
      .width('100%')
      .height(360)

      // 操作按钮
      Row() {
        Button() {
          Column() {
            Text('😕')
              .fontSize(32)
            Text('不认识')
              .fontSize(16)
              .fontColor('#FFFFFF')
              .margin({ top: 8 })
          }
        }
        .type(ButtonType.Normal)
        .backgroundColor('#D63031')
        .borderRadius(16)
        .width(140)
        .height(80)
        .onClick(() => {
          if (this.onDontKnow) {
            this.onDontKnow(this.word);
          }
        })

        Button() {
          Column() {
            Text('😊')
              .fontSize(32)
            Text('认识')
              .fontSize(16)
              .fontColor('#FFFFFF')
              .margin({ top: 8 })
          }
        }
        .type(ButtonType.Normal)
        .backgroundColor('#00B894')
        .borderRadius(16)
        .width(140)
        .height(80)
        .margin({ left: 20 })
        .onClick(() => {
          if (this.onKnow) {
            this.onKnow(this.word);
          }
        })
      }
      .margin({ top: 24 })
      .justifyContent(FlexAlign.Center)
    }
    .width('100%')
    .padding({ left: 20, right: 20 })
  }
}

/**
 * 简单词卡组件（用于词库列表）
 */
@Component
export struct SimpleWordCard {
  @Prop word: Word;
  onTap?: (word: Word) => void;

  build() {
    Row() {
      Text(this.word.emoji)
        .fontSize(32)
        .margin({ right: 12 })

      Column() {
        Text(this.word.word)
          .fontSize(18)
          .fontWeight(FontWeight.Medium)
          .fontColor('#2D3436')

        Text(this.word.meanings[0])
          .fontSize(14)
          .fontColor('#636E72')
          .maxLines(1)
          .textOverflow({ overflow: TextOverflow.Ellipsis })
          .margin({ top: 4 })
      }
      .alignItems(HorizontalAlign.Start)
      .layoutWeight(1)

      if (this.word.learned) {
        Text('✓')
          .fontSize(20)
          .fontColor('#00B894')
      }
    }
    .width('100%')
    .padding(16)
    .backgroundColor('#FFFFFF')
    .borderRadius(12)
    .shadow({ radius: 8, color: '#0A000000', offsetX: 0, offsetY: 2 })
    .margin({ bottom: 12 })
    .onClick(() => {
      if (this.onTap) {
        this.onTap(this.word);
      }
    })
  }
}

/**
 * 分类卡片组件
 */
@Component
export struct CategoryCard {
  @Prop category: string;
  @Prop name: string;
  @Prop icon: string;
  @Prop wordCount: number;
  @Prop learnedCount: number;
  @Prop color: string;
  onTap?: (category: string) => void;

  build() {
    Column() {
      Text(this.icon)
        .fontSize(48)
        .margin({ bottom: 12 })

      Text(this.name)
        .fontSize(18)
        .fontWeight(FontWeight.Bold)
        .fontColor('#2D3436')
        .margin({ bottom: 8 })

      Text(`${this.learnedCount}/${this.wordCount}`)
        .fontSize(14)
        .fontColor('#636E72')
        .margin({ bottom: 12 })

      // 进度条
      Stack() {
        Rect()
          .width('100%')
          .height(6)
          .fill('#E0E0E0')
          .radius(3)

        Rect()
          .width(`${(this.learnedCount / this.wordCount) * 100}%`)
          .height(6)
          .fill(this.color)
          .radius(3)
      }
      .width('100%')
    }
    .width('100%')
    .padding(20)
    .backgroundColor('#FFFFFF')
    .borderRadius(16)
    .shadow({ radius: 12, color: '#0A000000', offsetX: 0, offsetY: 2 })
    .onClick(() => {
      if (this.onTap) {
        this.onTap(this.category);
      }
    })
  }
}
