import router from '@ohos.router';
import { StorageManager } from '../utils/StorageManager';
import { VocabularyDatabase } from '../data/VocabularyDatabase';
import { QuizResult } from '../model/QuizResult';

/**
 * 个人中心页面
 */
@Entry
@Component
struct ProfilePage {
  @State totalWordsLearned: number = 0;
  @State streakDays: number = 0;
  @State wordsLearnedToday: number = 0;
  @State totalStudyTime: number = 0;
  @State dailyGoal: number = 20;
  @State achievements: string[] = [];
  @State quizHistory: QuizResult[] = [];
  @State categoriesProgress: Map<string, number> = new Map();

  private storageManager = StorageManager.getInstance();
  private database = VocabularyDatabase.getInstance();

  async aboutToAppear() {
    await this.loadData();
  }

  private async loadData() {
    try {
      // 加载用户进度
      const progress = await this.storageManager.getUserProgress();
      this.totalWordsLearned = progress.totalWordsLearned;
      this.streakDays = progress.streakDays;
      this.wordsLearnedToday = progress.wordsLearnedToday;
      this.totalStudyTime = progress.totalStudyTime;
      this.dailyGoal = progress.dailyGoal;
      this.achievements = progress.achievements;
      this.categoriesProgress = progress.categoriesProgress;

      // 加载测试历史
      this.quizHistory = await this.storageManager.getQuizHistory();
    } catch (error) {
      console.error('Failed to load profile data:', error);
    }
  }

  private formatTime(seconds: number): string {
    const hours = Math.floor(seconds / 3600);
    const minutes = Math.floor((seconds % 3600) / 60);
    if (hours > 0) {
      return `${hours}小时${minutes}分钟`;
    }
    return `${minutes}分钟`;
  }

  private getAchievementIcon(achievement: string): string {
    const icons: Record<string, string> = {
      'first_blood': '🎯',
      'week_streak': '🔥',
      'century': '💯',
      'speed_learner': '⚡',
      'perfect_quiz': '🌟',
      'month_streak': '🏆',
      'thousand_words': '📚'
    };
    return icons[achievement] || '🎖️';
  }

  private getAchievementName(achievement: string): string {
    const names: Record<string, string> = {
      'first_blood': '初出茅庐',
      'week_streak': '七日坚持',
      'century': '百词斩',
      'speed_learner': '速记高手',
      'perfect_quiz': '满分达人',
      'month_streak': '月度学霸',
      'thousand_words': '千词王者'
    };
    return names[achievement] || achievement;
  }

  build() {
    Scroll() {
      Column() {
        // 用户头像区域
        Column() {
          Row() {
            Column() {
              Text('👤')
                .fontSize(48)
                .margin({ bottom: 8 })

              Text('WordMaster 学员')
                .fontSize(20)
                .fontWeight(FontWeight.Bold)
                .fontColor('#2D3436')

              Text('坚持学习，每天进步')
                .fontSize(14)
                .fontColor('#636E72')
                .margin({ top: 4 })
            }
            .layoutWeight(1)

            // 返回按钮
            Text('✕')
              .fontSize(24)
              .fontColor('#636E72')
              .onClick(() => {
                router.back();
              })
          }
          .width('100%')

          // 今日目标进度
          Column() {
            Row() {
              Text('今日目标')
                .fontSize(14)
                .fontColor('#636E72')

              Blank()

              Text(`${this.wordsLearnedToday}/${this.dailyGoal}`)
                .fontSize(14)
                .fontWeight(FontWeight.Medium)
                .fontColor('#6C5CE7')
            }
            .width('100%')
            .margin({ bottom: 8 })

            Stack() {
              Rect()
                .width('100%')
                .height(8)
                .fill('#E0E0E0')
                .radius(4)

              Rect()
                .width(`${Math.min((this.wordsLearnedToday / this.dailyGoal) * 100, 100)}%`)
                .height(8)
                .fill('#6C5CE7')
                .radius(4)
            }
            .width('100%')
          }
          .width('100%')
          .padding(16)
          .backgroundColor('#F8F9FA')
          .borderRadius(12)
          .margin({ top: 16 })
        }
        .width('100%')
        .padding(20)
        .backgroundColor('#FFFFFF')
        .borderRadius(0)
        .margin({ bottom: 20 })

        // 学习统计
        Column() {
          Text('学习统计')
            .fontSize(18)
            .fontWeight(FontWeight.Bold)
            .fontColor('#2D3436')
            .width('100%')
            .margin({ bottom: 16 })

          Grid() {
            GridItem() {
              this.StatCard('📚', '累计学习', `${this.totalWordsLearned}`, '个单词')
            }

            GridItem() {
              this.StatCard('🔥', '连续天数', `${this.streakDays}`, '天')
            }

            GridItem() {
              this.StatCard('⏱️', '学习时长', this.formatTime(this.totalStudyTime), '')
            }

            GridItem() {
              this.StatCard('📅', '今日学习', `${this.wordsLearnedToday}`, '个')
            }
          }
          .columnsTemplate('1fr 1fr')
          .columnsGap(12)
          .rowsGap(12)
          .width('100%')
        }
        .width('100%')
        .padding(20)
        .backgroundColor('#FFFFFF')
        .borderRadius(16)
        .margin({ bottom: 20 })

        // 成就展示
        Column() {
          Row() {
            Text('我的成就')
              .fontSize(18)
              .fontWeight(FontWeight.Bold)
              .fontColor('#2D3436')
              .layoutWeight(1)

            if (this.achievements.length > 0) {
              Text(`${this.achievements.length}个`)
                .fontSize(14)
                .fontColor('#6C5CE7')
            }
          }
          .width('100%')
          .margin({ bottom: 16 })

          if (this.achievements.length > 0) {
            Flex({ wrap: FlexWrap.Wrap }) {
              ForEach(this.achievements, (achievement: string) => {
                Row() {
                  Text(this.getAchievementIcon(achievement))
                    .fontSize(20)
                    .margin({ right: 4 })

                  Text(this.getAchievementName(achievement))
                    .fontSize(14)
                    .fontColor('#2D3436')
                }
                .padding({ left: 12, right: 12, top: 8, bottom: 8 })
                .backgroundColor('#F8F9FA')
                .borderRadius(20)
                .margin({ right: 8, bottom: 8 })
              })
            }
            .width('100%')
          } else {
            Row() {
              Text('暂无成就，继续加油！')
                .fontSize(14)
                .fontColor('#636E72')
            }
            .width('100%')
            .justifyContent(FlexAlign.Center)
            .padding(20)
          }
        }
        .width('100%')
        .padding(20)
        .backgroundColor('#FFFFFF')
        .borderRadius(16)
        .margin({ bottom: 20 })

        // 测试历史
        Column() {
          Row() {
            Text('测试记录')
              .fontSize(18)
              .fontWeight(FontWeight.Bold)
              .fontColor('#2D3436')
              .layoutWeight(1)

            if (this.quizHistory.length > 0) {
              Text(`共${this.quizHistory.length}次`)
                .fontSize(14)
                .fontColor('#636E72')
            }
          }
          .width('100%')
          .margin({ bottom: 16 })

          if (this.quizHistory.length > 0) {
            Column() {
              ForEach(this.quizHistory.slice(-5).reverse(), (record: QuizResult) => {
                Row() {
                  Column() {
                    Text(`${record.accuracy}%`)
                      .fontSize(20)
                      .fontWeight(FontWeight.Bold)
                      .fontColor(record.accuracy >= 80 ? '#00B894' : (record.accuracy >= 60 ? '#6C5CE7' : '#D63031'))

                    Text(`${record.correctCount}/${record.totalQuestions}正确`)
                      .fontSize(12)
                      .fontColor('#636E72')
                      .margin({ top: 4 })
                  }
                  .alignItems(HorizontalAlign.Start)

                  Blank()

                  Text(this.formatTime(record.timeSpent))
                    .fontSize(14)
                    .fontColor('#636E72')
                }
                .width('100%')
                .padding(12)
                .backgroundColor('#F8F9FA')
                .borderRadius(8)
                .margin({ bottom: 8 })
              })
            }
            .width('100%')
          } else {
            Row() {
              Text('还没有测试记录，去测试一下吧！')
                .fontSize(14)
                .fontColor('#636E72')
            }
            .width('100%')
            .justifyContent(FlexAlign.Center)
            .padding(20)
          }
        }
        .width('100%')
        .padding(20)
        .backgroundColor('#FFFFFF')
        .borderRadius(16)
        .margin({ bottom: 20 })

        // 设置选项
        Column() {
          Text('设置')
            .fontSize(18)
            .fontWeight(FontWeight.Bold)
            .fontColor('#2D3436')
            .width('100%')
            .margin({ bottom: 16 })

          // 每日目标设置
          Row() {
            Column() {
              Text('每日学习目标')
                .fontSize(16)
                .fontColor('#2D3436')

              Text('当前: ' + this.dailyGoal + '个单词')
                .fontSize(14)
                .fontColor('#636E72')
                .margin({ top: 4 })
            }
            .alignItems(HorizontalAlign.Start)
            .layoutWeight(1)

            Text('›')
              .fontSize(20)
              .fontColor('#636E72')
          }
          .width('100%')
          .padding(16)
          .backgroundColor('#F8F9FA')
          .borderRadius(12)
          .margin({ bottom: 12 })
          .onClick(() => {
            this.showDailyGoalDialog();
          })

          // 清除数据
          Row() {
            Column() {
              Text('清除学习数据')
                .fontSize(16)
                .fontColor('#D63031')

              Text('将清除所有学习记录')
                .fontSize(14)
                .fontColor('#636E72')
                .margin({ top: 4 })
            }
            .alignItems(HorizontalAlign.Start)
            .layoutWeight(1)

            Text('›')
              .fontSize(20)
              .fontColor('#D63031')
          }
          .width('100%')
          .padding(16)
          .backgroundColor('#FADBD8')
          .borderRadius(12)
          .onClick(() => {
            this.showClearDataDialog();
          })
        }
        .width('100%')
        .padding(20)
        .backgroundColor('#FFFFFF')
        .borderRadius(16)
        .margin({ bottom: 100 })
      }
      .width('100%')
      .padding({ left: 20, right: 20, top: 20 })
    }
    .width('100%')
    .height('100%')
    .backgroundColor('#F5F6FA')
  }

  @Builder
  StatCard(icon: string, title: string, value: string, unit: string) {
    Column() {
      Text(icon)
        .fontSize(32)
        .margin({ bottom: 8 })

      Text(value)
        .fontSize(24)
        .fontWeight(FontWeight.Bold)
        .fontColor('#2D3436')
        .margin({ bottom: 4 })

      Text(title)
        .fontSize(12)
        .fontColor('#636E72')

      if (unit) {
        Text(unit)
          .fontSize(12)
          .fontColor('#6C5CE7')
          .margin({ top: 2 })
      }
    }
    .width('100%')
    .padding(16)
    .backgroundColor('#F8F9FA')
    .borderRadius(12)
    .alignItems(HorizontalAlign.Center)
  }

  private showDailyGoalDialog(): void {
    AlertDialog.show({
      title: '设置每日目标',
      message: `当前目标: ${this.dailyGoal}个单词`,
      buttons: [
        {
          text: '10个',
          textColor: '#6C5CE7',
          action: () => this.updateDailyGoal(10)
        },
        {
          text: '20个',
          textColor: '#6C5CE7',
          action: () => this.updateDailyGoal(20)
        },
        {
          text: '30个',
          textColor: '#6C5CE7',
          action: () => this.updateDailyGoal(30)
        },
        {
          text: '50个',
          textColor: '#6C5CE7',
          action: () => this.updateDailyGoal(50)
        },
        {
          text: '取消',
          textColor: '#636E72'
        }
      ]
    });
  }

  private async updateDailyGoal(goal: number): Promise<void> {
    await this.storageManager.setDailyGoal(goal);
    this.dailyGoal = goal;
  }

  private showClearDataDialog(): void {
    AlertDialog.show({
      title: '确认清除',
      message: '确定要清除所有学习数据吗？此操作不可恢复。',
      primaryButton: {
        value: '取消',
        textColor: '#636E72'
      },
      secondaryButton: {
        value: '确定清除',
        textColor: '#D63031',
        action: async () => {
          await this.storageManager.clearAllData();
          this.loadData();
        }
      }
    });
  }
}
