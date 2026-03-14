import router from '@ohos.router';
import { VocabularyDatabase } from '../data/VocabularyDatabase';
import { StorageManager } from '../utils/StorageManager';
import { Word } from '../model/Word';
import { QuizQuestion, QuizResult } from '../model/QuizQuestion';

/**
 * 测试页面
 */
@Entry
@Component
struct QuizPage {
  @State questions: QuizQuestion[] = [];
  @State currentIndex: number = 0;
  @State isCompleted: boolean = false;
  @State result: QuizResult | null = null;
  @State categoryId: string = 'cet4';
  @State selectedAnswer: number = -1;
  @State showResult: boolean = false;

  private database = VocabularyDatabase.getInstance();
  private storageManager = StorageManager.getInstance();
  private sessionStartTime: number = 0;

  async aboutToAppear() {
    const params = router.getParams() as Record<string, Object>;
    this.categoryId = (params?.['category'] as string) || 'cet4';
    this.sessionStartTime = Date.now();
    await this.initQuiz();
  }

  private async initQuiz() {
    try {
      // 获取随机单词作为题目
      const words = this.database.getRandomWords(10, this.categoryId);
      const wordsWithState = await this.storageManager.applyWordStates(words);

      // 生成题目
      this.questions = wordsWithState.map(word => this.createQuestion(word));
    } catch (error) {
      console.error('Failed to initialize quiz:', error);
    }
  }

  private createQuestion(word: Word): QuizQuestion {
    // 获取所有单词的释义作为选项
    const allWords = this.database.getAllWords();
    const allMeanings = allWords
      .filter(w => w.id !== word.id)
      .flatMap(w => w.meanings);

    // 随机选择3个错误选项
    const wrongOptions: string[] = [];
    const usedMeanings = new Set<string>();

    while (wrongOptions.length < 3 && usedMeanings.size < allMeanings.length) {
      const randomMeaning = allMeanings[Math.floor(Math.random() * allMeanings.length)];
      if (!usedMeanings.has(randomMeaning)) {
        wrongOptions.push(randomMeaning);
        usedMeanings.add(randomMeaning);
      }
    }

    // 组合所有选项
    const allOptions = [...word.meanings.slice(0, 1), ...wrongOptions];

    // 随机打乱选项顺序
    const shuffled = allOptions.sort(() => Math.random() - 0.5);
    const correctIndex = shuffled.indexOf(word.meanings[0]);

    return {
      word: word,
      options: shuffled,
      correctIndex: correctIndex
    };
  }

  private selectAnswer(index: number) {
    if (this.showResult) return;

    this.selectedAnswer = index;
    this.showResult = true;

    const question = this.questions[this.currentIndex];
    question.selectedIndex = index;
    question.isCorrect = index === question.correctIndex;

    // 延迟后自动进入下一题
    setTimeout(() => {
      this.nextQuestion();
    }, 1500);
  }

  private nextQuestion() {
    this.selectedAnswer = -1;
    this.showResult = false;
    this.currentIndex++;

    if (this.currentIndex >= this.questions.length) {
      this.completeQuiz();
    }
  }

  private async completeQuiz() {
    const correctCount = this.questions.filter(q => q.isCorrect).length;
    const wrongCount = this.questions.length - correctCount;
    const duration = Math.floor((Date.now() - this.sessionStartTime) / 1000);

    this.result = {
      totalQuestions: this.questions.length,
      correctCount: correctCount,
      wrongCount: wrongCount,
      accuracy: Math.round((correctCount / this.questions.length) * 100),
      timeSpent: duration,
      timestamp: Date.now()
    };

    this.isCompleted = true;

    // 保存测试结果
    await this.storageManager.saveQuizResult(this.result);

    // 更新错题状态
    const wrongWords = this.questions
      .filter(q => !q.isCorrect)
      .map(q => q.word);

    for (let word of wrongWords) {
      word.reviewCount++;
      word.learned = false;
      word.lastReviewTime = Date.now();
    }

    if (wrongWords.length > 0) {
      await this.storageManager.saveWordStates(wrongWords);
    }
  }

  build() {
    Column() {
      if (this.isCompleted && this.result) {
        this.ResultView();
      } else if (this.questions.length > 0) {
        this.QuizView();
      } else {
        this.LoadingView();
      }
    }
    .width('100%')
    .height('100%')
    .backgroundColor('#F5F6FA')
  }

  @Builder
  QuizView() {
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
              Text(`题目 ${this.currentIndex + 1}/${this.questions.length}`)
                .fontSize(16)
                .fontWeight(FontWeight.Medium)
                .fontColor('#2D3436')

              Blank()

              Text(`正确 ${this.questions.filter(q => q.isCorrect === true).length}`)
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
                .width(`${(this.currentIndex / this.questions.length) * 100}%`)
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

        // 题目卡片
        Column() {
          // 单词
          Text(this.questions[this.currentIndex].word.emoji)
            .fontSize(64)
            .margin({ top: 40, bottom: 16 })

          Text(this.questions[this.currentIndex].word.word)
            .fontSize(36)
            .fontWeight(FontWeight.Bold)
            .fontColor('#2D3436')
            .margin({ bottom: 8 })

          Text(this.questions[this.currentIndex].word.pronunciation)
            .fontSize(18)
            .fontColor('#636E72')
            .margin({ bottom: 40 })

          // 选项
          Column() {
            ForEach(this.questions[this.currentIndex].options, (option: string, index: number) => {
              this.OptionButton(option, index);
            })
          }
          .width('100%')
        }
        .width('100%')
        .padding({ left: 20, right: 20, bottom: 40 })
      }
    }
    .width('100%')
    .height('100%')
  }

  @Builder
  OptionButton(option: string, index: number) {
    const question = this.questions[this.currentIndex];
    const isSelected = this.selectedAnswer === index;
    const isCorrect = question.correctIndex === index;
    const showCorrect = this.showResult && isCorrect;
    const showWrong = this.showResult && isSelected && !isCorrect;

    Row() {
      Text(String.fromCharCode(65 + index))
        .fontSize(18)
        .fontWeight(FontWeight.Medium)
        .fontColor('#FFFFFF')
        .width(32)
        .height(32)
        .backgroundColor(isSelected ? '#6C5CE7' : (showCorrect ? '#00B894' : (showWrong ? '#D63031' : '#A29BFE')))
        .borderRadius(16)
        .textAlign(TextAlign.Center)

      Text(option)
        .fontSize(16)
        .fontColor(showCorrect ? '#00B894' : (showWrong ? '#D63031' : '#2D3436'))
        .layoutWeight(1)
        .margin({ left: 12 })
    }
    .width('100%')
    .padding(16)
    .backgroundColor(showCorrect ? '#E8F8F5' : (showWrong ? '#FADBD8' : (isSelected ? '#EEF2FF' : '#FFFFFF')))
    .borderRadius(12)
    .margin({ bottom: 12 })
    .border({
      width: 2,
      color: showCorrect ? '#00B894' : (showWrong ? '#D63031' : (isSelected ? '#6C5CE7' : 'transparent'))
    })
    .onClick(() => {
      this.selectAnswer(index);
    })
  }

  @Builder
  ResultView() {
    Scroll() {
      Column() {
        // 完成图标
        Text(this.result!.accuracy >= 80 ? '🏆' : (this.result!.accuracy >= 60 ? '👍' : '💪'))
          .fontSize(80)
          .margin({ top: 80, bottom: 24 })

        Text(this.result!.accuracy >= 80 ? '太棒了！' : (this.result!.accuracy >= 60 ? '表现不错！' : '继续加油！'))
          .fontSize(24)
          .fontWeight(FontWeight.Bold)
          .fontColor('#2D3436')
          .margin({ bottom: 12 })

        Text(`正确率 ${this.result!.accuracy}%`)
          .fontSize(18)
          .fontColor('#6C5CE7')
          .margin({ bottom: 40 })

        // 统计卡片
        Column() {
          Row() {
            Column() {
              Text(`${this.result!.correctCount}`)
                .fontSize(32)
                .fontWeight(FontWeight.Bold)
                .fontColor('#00B894')
              Text('正确')
                .fontSize(14)
                .fontColor('#636E72')
                .margin({ top: 4 })
            }
            .layoutWeight(1)

            Column() {
              Text(`${this.result!.wrongCount}`)
                .fontSize(32)
                .fontWeight(FontWeight.Bold)
                .fontColor('#D63031')
              Text('错误')
                .fontSize(14)
                .fontColor('#636E72')
                .margin({ top: 4 })
            }
            .layoutWeight(1)

            Column() {
              Text(`${Math.floor(this.result!.timeSpent / 60)}:${(this.result!.timeSpent % 60).toString().padStart(2, '0')}`)
                .fontSize(20)
                .fontWeight(FontWeight.Bold)
                .fontColor('#6C5CE7')
              Text('用时')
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
        Button('再测一次')
          .fontSize(18)
          .fontColor('#FFFFFF')
          .backgroundColor('#6C5CE7')
          .borderRadius(12)
          .width(200)
          .height(50)
          .margin({ bottom: 16 })
          .onClick(() => {
            this.currentIndex = 0;
            this.isCompleted = false;
            this.result = null;
            this.showResult = false;
            this.selectedAnswer = -1;
            this.sessionStartTime = Date.now();
            this.initQuiz();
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
      .padding({ left: 20, right: 20, bottom: 100 })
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

      Text('正在生成测试题目...')
        .fontSize(16)
        .fontColor('#636E72')
    }
    .width('100%')
    .height('100%')
    .justifyContent(FlexAlign.Center)
  }
}
