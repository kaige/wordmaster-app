import router from '@ohos.router';
import { VocabularyDatabase } from '../data/VocabularyDatabase';
import { StorageManager } from '../utils/StorageManager';
import { Word } from '../model/Word';
import { WordCard } from '../components/WordCard';

/**
 * 学习页面
 */
@Entry
@Component
struct LearnPage {
  @State currentWord: Word | null = null;
  @State currentIndex: number = 0;
  @State totalWords: number = 0;
  @State learnedCount: number = 0;
  @State isCompleted: boolean = false;
  @State sessionStartTime: number = 0;
  @State categoryId: string = 'cet4';

  private learningQueue: Word[] = [];
  private database = VocabularyDatabase.getInstance();
  private storageManager = StorageManager.getInstance();

  async aboutToAppear() {
    const params = router.getParams() as Record<string, Object>;
    this.categoryId = (params?.['category'] as string) || 'cet4';
    this.sessionStartTime = Date.now();
    await this.initLearningSession();
  }

  private async initLearningSession() {
    try {
      // 获取学习队列
      const allWords = this.database.getWordsByCategory(this.categoryId);
      const wordsWithState = await this.storageManager.applyWordStates(allWords);

      // 筛选待学习单词（优先复习不认识的）
      this.learningQueue = wordsWithState
        .sort((a, b) => {
          // 未学过的优先
          if (a.reviewCount === 0 && b.reviewCount > 0) return -1;
          if (a.reviewCount > 0 && b.reviewCount === 0) return 1;

          // 按正确率排序
          const aAccuracy = a.reviewCount > 0 ? a.correctCount / a.reviewCount : 0;
          const bAccuracy = b.reviewCount > 0 ? b.correctCount / b.reviewCount : 0;
          return aAccuracy - bAccuracy;
        })
        .slice(0, 20); // 每次学习20个单词

      this.totalWords = this.learningQueue.length;

      if (this.learningQueue.length > 0) {
        this.currentWord = this.learningQueue[0];
      } else {
        this.isCompleted = true;
      }
    } catch (error) {
      console.error('Failed to initialize learning session:', error);
    }
  }

  private async handleKnow(word: Word) {
    await this.recordAnswer(word, true);
    this.moveToNext();
  }

  private async handleDontKnow(word: Word) {
    await this.recordAnswer(word, false);
    this.moveToNext();
  }

  private async recordAnswer(word: Word, isCorrect: boolean) {
    // 更新单词状态
    word.reviewCount++;
    if (isCorrect) {
      word.correctCount++;
      word.learned = true;
      this.learnedCount++;
    } else {
      word.learned = false;
    }
    word.lastReviewTime = Date.now();

    // 保存单词状态
    await this.storageManager.saveWordStates(this.learningQueue);
  }

  private moveToNext() {
    this.currentIndex++;

    if (this.currentIndex >= this.learningQueue.length) {
      this.completeSession();
    } else {
      this.currentWord = this.learningQueue[this.currentIndex];
    }
  }

  private async completeSession() {
    this.isCompleted = true;

    // 计算学习时长
    const duration = Math.floor((Date.now() - this.sessionStartTime) / 1000);

    // 更新用户进度
    await this.storageManager.updateDailyProgress(this.learnedCount);
    await this.storageManager.addStudyTime(duration);
  }

  build() {
    Column() {
      if (this.isCompleted) {
        this.CompletionView();
      } else if (this.currentWord) {
        this.LearningView();
      } else {
        this.LoadingView();
      }
    }
    .width('100%')
    .height('100%')
    .backgroundColor('#F5F6FA')
  }

  @Builder
  LearningView() {
    Scroll() {
      Column() {
        // 顶部进度栏
        Row() {
          // 返回按钮
          Text('‹')
            .fontSize(32)
            .fontColor('#6C5CE7')
            .onClick(() => {
              router.back();
            })

          Column() {
            Row() {
              Text(`单词 ${this.currentIndex + 1}/${this.totalWords}`)
                .fontSize(16)
                .fontWeight(FontWeight.Medium)
                .fontColor('#2D3436')

              Blank()

              Text(`已认识 ${this.learnedCount}`)
                .fontSize(14)
                .fontColor('#00B894')
            }
            .width('100%')

            // 进度条
            Stack() {
              Rect()
                .width('100%')
                .height(6)
                .fill('#E0E0E0')
                .radius(3)

              Rect()
                .width(`${(this.currentIndex / this.totalWords) * 100}%`)
                .height(6)
                .fill('#6C5CE7')
                .radius(3)
            }
            .width('100%')
            .margin({ top: 8 })
          }
          .layoutWeight(1)
          .margin({ left: 12, right: 12 })
        }
        .width('100%')
        .padding({ left: 20, right: 20, top: 20, bottom: 20 })

        // 单词卡片
        if (this.currentWord) {
          WordCard({
            word: this.currentWord,
            onKnow: (word: Word) => this.handleKnow(word),
            onDontKnow: (word: Word) => this.handleDontKnow(word)
          })
        }
      }
    }
    .width('100%')
    .height('100%')
  }

  @Builder
  CompletionView() {
    Column() {
      // 完成图标
      Text('🎉')
        .fontSize(80)
        .margin({ top: 80, bottom: 24 })

      Text('本次学习完成！')
        .fontSize(24)
        .fontWeight(FontWeight.Bold)
        .fontColor('#2D3436')
        .margin({ bottom: 12 })

      Text(`你学习了 ${this.totalWords} 个单词，认识了 ${this.learnedCount} 个`)
        .fontSize(16)
        .fontColor('#636E72')
        .margin({ bottom: 40 })

      // 统计卡片
      Column() {
        Row() {
          Column() {
            Text(`${this.learnedCount}`)
              .fontSize(32)
              .fontWeight(FontWeight.Bold)
              .fontColor('#00B894')
            Text('已认识')
              .fontSize(14)
              .fontColor('#636E72')
              .margin({ top: 4 })
          }
          .layoutWeight(1)

          Column() {
            Text(`${this.totalWords - this.learnedCount}`)
              .fontSize(32)
              .fontWeight(FontWeight.Bold)
              .fontColor('#D63031')
            Text('需复习')
              .fontSize(14)
              .fontColor('#636E72')
              .margin({ top: 4 })
          }
          .layoutWeight(1)

          Column() {
            Text(`${Math.floor((Date.now() - this.sessionStartTime) / 1000 / 60)}分钟`)
              .fontSize(20)
              .fontWeight(FontWeight.Bold)
              .fontColor('#6C5CE7')
            Text('学习时长')
              .fontSize(14)
              .fontColor('#636E72')
              .margin({ top: 4 })
          }
          .layoutWeight(1)
        }
        .width('100%')
      }
      .width('100%')
      .padding(24)
      .backgroundColor('#FFFFFF')
      .borderRadius(16)
      .margin({ bottom: 40 })

      // 操作按钮
      Button('继续学习')
        .fontSize(18)
        .fontColor('#FFFFFF')
        .backgroundColor('#6C5CE7')
        .borderRadius(12)
        .width(200)
        .height(50)
        .margin({ bottom: 16 })
        .onClick(() => {
          this.currentIndex = 0;
          this.learnedCount = 0;
          this.isCompleted = false;
          this.sessionStartTime = Date.now();
          this.initLearningSession();
        })

      Button('返回首页')
        .fontSize(18)
        .fontColor('#6C5CE7')
        .backgroundColor('#FFFFFF')
        .borderColor('#6C5CE7')
        .borderWidth(2)
        .borderRadius(12)
        .width(200)
        .height(50)
        .onClick(() => {
          router.back();
        })
    }
    .width('100%')
    .height('100%')
    .alignItems(HorizontalAlign.Center)
  }

  @Builder
  LoadingView() {
    Column() {
      LoadingProgress()
        .width(50)
        .height(50)
        .color('#6C5CE7')
        .margin({ bottom: 16 })

      Text('正在准备学习内容...')
        .fontSize(16)
        .fontColor('#636E72')
    }
    .width('100%')
    .height('100%')
    .justifyContent(FlexAlign.Center)
  }
}
