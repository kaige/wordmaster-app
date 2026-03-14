import router from '@ohos.router';
import { VocabularyDatabase } from '../data/VocabularyDatabase';
import { StorageManager } from '../utils/StorageManager';
import { WordCategory } from '../model/WordCategory';
import { WordCard, CategoryCard } from '../components/WordCard';

/**
 * 首页
 */
@Entry
@Component
struct IndexPage {
  @State currentTabIndex: number = 0;
  @State selectedCategory: string = '';
  @State todayLearned: number = 0;
  @State totalLearned: number = 0;
  @State streakDays: number = 0;
  @State dailyGoal: number = 20;
  @State categories: WordCategory[] = [];
  @State isLoading: boolean = true;

  private database = VocabularyDatabase.getInstance();
  private storageManager = StorageManager.getInstance();

  async aboutToAppear() {
    console.info('IndexPage aboutToAppear');
    await this.loadData();
    this.isLoading = false;
  }

  private async loadData() {
    try {
      console.info('Starting to load data');

      // 加载用户进度
      const progress = await this.storageManager.getUserProgress();
      this.todayLearned = progress.wordsLearnedToday;
      this.totalLearned = progress.totalWordsLearned;
      this.streakDays = progress.streakDays;
      this.dailyGoal = progress.dailyGoal;
      console.info('User progress loaded');

      // 加载分类数据
      const baseCategories = this.database.getCategories();
      const updatedCategories: WordCategory[] = [];

      // 更新每个分类的学习进度
      for (let i = 0; i < baseCategories.length; i++) {
        const category = baseCategories[i];
        const words = await this.storageManager.applyWordStates(
          this.database.getWordsByCategory(category.id)
        );
        const updatedCategory: WordCategory = {
          id: category.id,
          name: category.name,
          description: category.description,
          icon: category.icon,
          wordCount: category.wordCount,
          learnedCount: words.filter(w => w.learned).length
        };
        updatedCategories.push(updatedCategory);
      }

      this.categories = updatedCategories;
      console.info('Categories loaded, count: ' + this.categories.length);
    } catch (error) {
      console.error('Failed to load data:', error);
    }
  }

  build() {
    if (this.isLoading) {
      // 加载中界面
      Column() {
        Text('加载中...')
          .fontSize(24)
          .fontColor('#6C5CE7')
      }
      .width('100%')
      .height('100%')
      .justifyContent(FlexAlign.Center)
      .backgroundColor('#F5F6FA')
    } else {
      Tabs({ index: this.currentTabIndex }) {
        // 首页标签
        TabContent() {
          this.HomeContent();
        }
        .tabBar(this.TabBuilder('首页', 0, '🏠'))

        // 学习标签
        TabContent() {
          this.LearnContent();
        }
        .tabBar(this.TabBuilder('学习', 1, '📖'))

        // 测试标签
        TabContent() {
          this.QuizContent();
        }
        .tabBar(this.TabBuilder('测试', 2, '📝'))

        // 我的标签
        TabContent() {
          this.ProfileContent();
        }
        .tabBar(this.TabBuilder('我的', 3, '👤'))
      }
      .barPosition(BarPosition.End)
      .onChange((index: number) => {
        this.currentTabIndex = index;
      })
      .backgroundColor('#F5F6FA')
    }
  }

  @Builder
  TabBuilder(title: string, index: number, icon: string) {
    Column() {
      Text(icon)
        .fontSize(24)
        .fontColor(this.currentTabIndex === index ? '#6C5CE7' : '#636E72')
      Text(title)
        .fontSize(12)
        .fontColor(this.currentTabIndex === index ? '#6C5CE7' : '#636E72')
        .margin({ top: 4 })
    }
    .width('100%')
    .height(60)
    .justifyContent(FlexAlign.Center)
  }

  @Builder
  HomeContent() {
    Scroll() {
      Column() {
        // 顶部统计卡片
        Column() {
          Row() {
            Column() {
              Text('🔥')
                .fontSize(32)
              Text(`${this.streakDays}天`)
                .fontSize(20)
                .fontWeight(FontWeight.Bold)
                .fontColor('#2D3436')
                .margin({ top: 4 })
              Text('连续学习')
                .fontSize(12)
                .fontColor('#636E72')
                .margin({ top: 2 })
            }
            .layoutWeight(1)

            Column() {
              Text('📚')
                .fontSize(32)
              Text(`${this.totalLearned}`)
                .fontSize(20)
                .fontWeight(FontWeight.Bold)
                .fontColor('#2D3436')
                .margin({ top: 4 })
              Text('累计学习')
                .fontSize(12)
                .fontColor('#636E72')
                .margin({ top: 2 })
            }
            .layoutWeight(1)

            Column() {
              Text('⭐')
                .fontSize(32)
              Text(`${this.todayLearned}/${this.dailyGoal}`)
                .fontSize(20)
                .fontWeight(FontWeight.Bold)
                .fontColor('#2D3436')
                .margin({ top: 4 })
              Text('今日目标')
                .fontSize(12)
                .fontColor('#636E72')
                .margin({ top: 2 })
            }
            .layoutWeight(1)
          }
          .width('100%')
          .padding({ top: 20, bottom: 20 })
        }
        .width('100%')
        .backgroundColor('#FFFFFF')
        .borderRadius(16)
        .padding({ left: 20, right: 20 })
        .margin({ bottom: 20 })

        // 词库分类
        Row() {
          Text('词库分类')
            .fontSize(20)
            .fontWeight(FontWeight.Bold)
            .fontColor('#2D3436')
            .layoutWeight(1)

          Text('查看全部')
            .fontSize(14)
            .fontColor('#6C5CE7')
            .onClick(() => {
              router.pushUrl({ url: 'pages/WordListPage' });
            })
        }
        .width('100%')
        .padding({ left: 4, right: 4, bottom: 16 })

        // 分类网格
        Grid() {
          ForEach(this.categories, (category: WordCategory) => {
            GridItem() {
              CategoryCard({
                category: category.id,
                name: category.name,
                icon: category.icon,
                wordCount: category.wordCount,
                learnedCount: category.learnedCount,
                color: '#6C5CE7',
                onTap: (categoryId: string) => {
                  this.selectedCategory = categoryId;
                  this.currentTabIndex = 1;
                }
              })
            }
          })
        }
        .columnsTemplate('1fr 1fr')
        .columnsGap(12)
        .rowsGap(12)
        .width('100%')
        .height(400)
      }
      .width('100%')
      .padding({ left: 20, right: 20, top: 20, bottom: 100 })
    }
    .width('100%')
    .height('100%')
    .backgroundColor('#F5F6FA')
  }

  @Builder
  LearnContent() {
    Column() {
      Text('开始学习')
        .fontSize(24)
        .fontWeight(FontWeight.Bold)
        .fontColor('#2D3436')
        .margin({ top: 40, bottom: 20 })

      Button('开始今日学习')
        .fontSize(18)
        .fontColor('#FFFFFF')
        .backgroundColor('#6C5CE7')
        .borderRadius(12)
        .width(200)
        .height(50)
        .onClick(() => {
          router.pushUrl({
            url: 'pages/LearnPage',
            params: { category: this.selectedCategory || 'cet4' }
          });
        })

      // 学习提示
      Column() {
        Text('💡 学习提示')
          .fontSize(16)
          .fontWeight(FontWeight.Medium)
          .fontColor('#2D3436')
          .margin({ bottom: 12 })

        Text('• 每天坚持学习20个单词')
          .fontSize(14)
          .fontColor('#636E72')
          .margin({ bottom: 8 })

        Text('• 点击卡片查看例句和翻译')
          .fontSize(14)
          .fontColor('#636E72')
          .margin({ bottom: 8 })

        Text('• 根据记忆情况选择认识或不认识')
          .fontSize(14)
          .fontColor('#636E72')
          .margin({ bottom: 8 })

        Text('• 系统会自动安排复习计划')
          .fontSize(14)
          .fontColor('#636E72')
      }
      .width('100%')
      .padding(20)
      .backgroundColor('#FFFFFF')
      .borderRadius(16)
      .margin({ top: 40 })
      .alignItems(HorizontalAlign.Start)
    }
    .width('100%')
    .height('100%')
    .backgroundColor('#F5F6FA')
    .padding({ left: 20, right: 20 })
  }

  @Builder
  QuizContent() {
    Column() {
      Text('单词测试')
        .fontSize(24)
        .fontWeight(FontWeight.Bold)
        .fontColor('#2D3436')
        .margin({ top: 40, bottom: 20 })

      Button('开始测试')
        .fontSize(18)
        .fontColor('#FFFFFF')
        .backgroundColor('#6C5CE7')
        .borderRadius(12)
        .width(200)
        .height(50)
        .onClick(() => {
          router.pushUrl({
            url: 'pages/QuizPage',
            params: { category: this.selectedCategory || 'cet4' }
          });
        })

      // 测试说明
      Column() {
        Text('📝 测试说明')
          .fontSize(16)
          .fontWeight(FontWeight.Medium)
          .fontColor('#2D3436')
          .margin({ bottom: 12 })

        Text('• 每次测试包含10道题目')
          .fontSize(14)
          .fontColor('#636E72')
          .margin({ bottom: 8 })

        Text('• 从四个选项中选择正确答案')
          .fontSize(14)
          .fontColor('#636E72')
          .margin({ bottom: 8 })

        Text('• 完成后查看得分和正确率')
          .fontSize(14)
          .fontColor('#636E72')
          .margin({ bottom: 8 })

        Text('• 错题会自动加入复习列表')
          .fontSize(14)
          .fontColor('#636E72')
      }
      .width('100%')
      .padding(20)
      .backgroundColor('#FFFFFF')
      .borderRadius(16)
      .margin({ top: 40 })
      .alignItems(HorizontalAlign.Start)
    }
    .width('100%')
    .height('100%')
    .backgroundColor('#F5F6FA')
    .padding({ left: 20, right: 20 })
  }

  @Builder
  ProfileContent() {
    Scroll() {
      Column() {
        // 用户信息
        Column() {
          Text('👤')
            .fontSize(64)
            .margin({ bottom: 16 })

          Text('WordMaster 学员')
            .fontSize(20)
            .fontWeight(FontWeight.Bold)
            .fontColor('#2D3436')
            .margin({ bottom: 8 })

          Text('坚持学习，每天进步')
            .fontSize(14)
            .fontColor('#636E72')
        }
        .width('100%')
        .padding(40)
        .backgroundColor('#FFFFFF')
        .borderRadius(16)
        .margin({ bottom: 20 })

        // 学习统计
        Column() {
          Text('学习统计')
            .fontSize(18)
            .fontWeight(FontWeight.Bold)
            .fontColor('#2D3436')
            .width('100%')
            .margin({ bottom: 20 })

          Row() {
            Column() {
              Text(`${this.totalLearned}`)
                .fontSize(28)
                .fontWeight(FontWeight.Bold)
                .fontColor('#6C5CE7')
              Text('总学习单词')
                .fontSize(14)
                .fontColor('#636E72')
                .margin({ top: 4 })
            }
            .layoutWeight(1)

            Column() {
              Text(`${this.streakDays}`)
                .fontSize(28)
                .fontWeight(FontWeight.Bold)
                .fontColor('#00B894')
              Text('连续学习天数')
                .fontSize(14)
                .fontColor('#636E72')
                .margin({ top: 4 })
            }
            .layoutWeight(1)
          }
          .width('100%')
        }
        .width('100%')
        .padding(20)
        .backgroundColor('#FFFFFF')
        .borderRadius(16)
        .margin({ bottom: 20 })

        // 设置选项
        Column() {
          Row() {
            Text('每日学习目标')
              .fontSize(16)
              .fontColor('#2D3436')
              .layoutWeight(1)

            Text(`${this.dailyGoal}个`)
              .fontSize(14)
              .fontColor('#636E72')
          }
          .width('100%')
          .padding(16)
          .backgroundColor('#F8F9FA')
          .borderRadius(12)
          .margin({ bottom: 12 })

          Row() {
            Text('清除学习数据')
              .fontSize(16)
              .fontColor('#D63031')
              .layoutWeight(1)

            Text('›')
              .fontSize(20)
              .fontColor('#D63031')
          }
          .width('100%')
          .padding(16)
          .backgroundColor('#F8F9FA')
          .borderRadius(12)
          .onClick(() => {
            this.showClearDataDialog();
          })
        }
        .width('100%')
        .padding(20)
        .backgroundColor('#FFFFFF')
        .borderRadius(16)
        .margin({ bottom: 20 })
      }
      .width('100%')
      .padding({ left: 20, right: 20, top: 20, bottom: 100 })
    }
    .width('100%')
    .height('100%')
    .backgroundColor('#F5F6FA')
  }

  private showClearDataDialog(): void {
    AlertDialog.show({
      title: '确认清除',
      message: '确定要清除所有学习数据吗？此操作不可恢复。',
      primaryButton: {
        value: '取消',
        action: () => {}
      },
      secondaryButton: {
        value: '确定',
        action: async () => {
          await this.storageManager.clearAllData();
          this.loadData();
        }
      }
    });
  }
}
