import router from '@ohos.router';
import { VocabularyDatabase } from '../data/VocabularyDatabase';
import { StorageManager } from '../utils/StorageManager';
import { Word, WordCategory } from '../model/Word';
import { SimpleWordCard, CategoryCard } from '../components/WordCard';

/**
 * 词库列表页面
 */
@Entry
@Component
struct WordListPage {
  @State currentTab: number = 0;
  @State categories: WordCategory[] = [];
  @State selectedCategory: string = 'cet4';
  @State words: Word[] = [];
  @State filterLearned: boolean = false;
  @State searchKeyword: string = '';

  private database = VocabularyDatabase.getInstance();
  private storageManager = StorageManager.getInstance();

  async aboutToAppear() {
    await this.loadData();
  }

  private async loadData() {
    try {
      // 加载分类
      this.categories = this.database.getCategories();

      // 更新分类学习进度
      for (let category of this.categories) {
        const categoryWords = await this.storageManager.applyWordStates(
          this.database.getWordsByCategory(category.id)
        );
        category.learnedCount = categoryWords.filter(w => w.learned).length;
      }

      // 加载当前分类的单词
      await this.loadCategoryWords(this.selectedCategory);
    } catch (error) {
      console.error('Failed to load word list:', error);
    }
  }

  private async loadCategoryWords(categoryId: string) {
    this.selectedCategory = categoryId;
    const allWords = this.database.getWordsByCategory(categoryId);
    this.words = await this.storageManager.applyWordStates(allWords);
  }

  private getFilteredWords(): Word[] {
    let filtered = [...this.words];

    // 按学习状态过滤
    if (this.filterLearned) {
      filtered = filtered.filter(w => w.learned);
    }

    // 按搜索关键词过滤
    if (this.searchKeyword) {
      const keyword = this.searchKeyword.toLowerCase();
      filtered = filtered.filter(w =>
        w.word.toLowerCase().includes(keyword) ||
        w.meanings.some(m => m.includes(keyword))
      );
    }

    return filtered;
  }

  private getCategoryColor(categoryId: string): string {
    const colors: Record<string, string> = {
      'cet4': '#6C5CE7',
      'cet6': '#00B894',
      'business': '#D63031',
      'daily': '#F39C12',
      'academic': '#9B59B6'
    };
    return colors[categoryId] || '#6C5CE7';
  }

  build() {
    Column() {
      // 顶部导航栏
      Row() {
        // 返回按钮
        Text('‹')
          .fontSize(32)
          .fontColor('#6C5CE7')
          .onClick(() => {
            router.back();
          })

        Text('词库')
          .fontSize(20)
          .fontWeight(FontWeight.Bold)
          .fontColor('#2D3436')
          .layoutWeight(1)
          .textAlign(TextAlign.Center)
          .margin({ right: 32 })
      }
      .width('100%')
      .padding({ left: 20, right: 20, top: 20, bottom: 20 })

      // 分类标签
      Scroll() {
        Row() {
          ForEach(this.categories, (category: WordCategory) => {
            Row() {
              Text(category.icon)
                .fontSize(16)
                .margin({ right: 4 })

              Text(category.name)
                .fontSize(14)
                .fontColor(this.selectedCategory === category.id ? '#FFFFFF' : '#2D3436')
            }
            .padding({ left: 16, right: 16, top: 10, bottom: 10 })
            .backgroundColor(this.selectedCategory === category.id ? this.getCategoryColor(category.id) : '#FFFFFF')
            .borderRadius(20)
            .margin({ right: 12 })
            .shadow({
              radius: 4,
              color: this.selectedCategory === category.id ? this.getCategoryColor(category.id) + '40' : '#0A000000',
              offsetX: 0,
              offsetY: 2
            })
            .onClick(() => {
              this.loadCategoryWords(category.id);
            })
          })
        }
      }
      .width('100%')
      .padding({ left: 20, right: 20 })
      .scrollable(ScrollDirection.Horizontal)
      .scrollBar(BarState.Off)
      .margin({ bottom: 16 })

      // 分类统计卡片
      Row() {
        Column() {
          Text(this.words.length.toString())
            .fontSize(24)
            .fontWeight(FontWeight.Bold)
            .fontColor('#2D3436')

          Text('总词汇')
            .fontSize(12)
            .fontColor('#636E72')
        }
        .layoutWeight(1)

        Column() {
          Text(this.words.filter(w => w.learned).length.toString())
            .fontSize(24)
            .fontWeight(FontWeight.Bold)
            .fontColor('#00B894')

          Text('已掌握')
            .fontSize(12)
            .fontColor('#636E72')
        }
        .layoutWeight(1)

        Column() {
          Text(this.words.filter(w => !w.learned).length.toString())
            .fontSize(24)
            .fontWeight(FontWeight.Bold)
            .fontColor('#D63031')

          Text('待学习')
            .fontSize(12)
            .fontColor('#636E72')
        }
        .layoutWeight(1)
      }
      .width('100%')
      .padding(16)
      .backgroundColor('#FFFFFF')
      .borderRadius(12)
      .margin({ left: 20, right: 20, bottom: 16 })

      // 搜索和过滤
      Row() {
        // 搜索框
        Row() {
          Text('🔍')
            .fontSize(16)
            .margin({ right: 8 })

          TextInput({ placeholder: '搜索单词或释义...', text: this.searchKeyword })
            .layoutWeight(1)
            .fontSize(14)
            .backgroundColor(Color.Transparent)
            .onChange((value: string) => {
              this.searchKeyword = value;
            })
        }
        .width('0')
        .layoutWeight(1)
        .padding({ left: 12, right: 12, top: 10, bottom: 10 })
        .backgroundColor('#FFFFFF')
        .borderRadius(8)
        .margin({ right: 12 })

        // 过滤按钮
        Row() {
          Text('✓')
            .fontSize(16)
            .fontColor(this.filterLearned ? '#FFFFFF' : '#6C5CE7')
        }
        .width(40)
        .height(40)
        .backgroundColor(this.filterLearned ? '#6C5CE7' : '#FFFFFF')
        .borderRadius(8)
        .justifyContent(FlexAlign.Center)
        .onClick(() => {
          this.filterLearned = !this.filterLearned;
        })
      }
      .width('100%')
      .padding({ left: 20, right: 20, bottom: 16 })

      // 单词列表
      if (this.getFilteredWords().length > 0) {
        List() {
          ForEach(this.getFilteredWords(), (word: Word) => {
            ListItem() {
              SimpleWordCard({
                word: word,
                onTap: (w: Word) => {
                  this.showWordDetail(w);
                }
              })
            }
          })
        }
        .width('100%')
        .layoutWeight(1)
        .padding({ left: 20, right: 20 })
        .divider({
          strokeWidth: 0,
          color: '#E0E0E0'
        })
      } else {
        Column() {
          Text('😕')
            .fontSize(64)
            .margin({ bottom: 16 })

          Text('没有找到匹配的单词')
            .fontSize(16)
            .fontColor('#636E72')

          if (this.searchKeyword || this.filterLearned) {
            Button('清除筛选')
              .fontSize(14)
              .fontColor('#FFFFFF')
              .backgroundColor('#6C5CE7')
              .borderRadius(8)
              .margin({ top: 16 })
              .onClick(() => {
                this.searchKeyword = '';
                this.filterLearned = false;
              })
          }
        }
        .width('100%')
        .layoutWeight(1)
        .justifyContent(FlexAlign.Center)
      }
    }
    .width('100%')
    .height('100%')
    .backgroundColor('#F5F6FA')
  }

  private showWordDetail(word: Word): void {
    // 创建自定义对话框显示单词详情
    AlertDialog.show({
      title: word.word,
      message: `
        ${word.pronunciation}

        ${word.meanings.map((m, i) => `${i + 1}. ${m}`).join('\n')}

        例句:
        ${word.exampleSentence}

        翻译:
        ${word.exampleTranslation}

        难度: ${'⭐'.repeat(word.difficulty)}
        ${word.learned ? '✓ 已掌握' : '○ 未掌握'}
        复习: ${word.reviewCount}次
        正确: ${word.correctCount}次
      `,
      buttons: [
        {
          text: '关闭',
          textColor: '#6C5CE7'
        },
        {
          text: '开始学习',
          textColor: '#00B894',
          action: () => {
            router.pushUrl({
              url: 'pages/LearnPage',
              params: { category: this.selectedCategory }
            });
          }
        }
      ]
    });
  }
}
