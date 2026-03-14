/**
 * 单词数据模型
 */
export interface Word {
  id: string;                    // 单词唯一标识
  word: string;                  // 英文单词
  pronunciation: string;         // 音标
  meanings: string[];            // 中文释义列表
  exampleSentence: string;       // 例句
  exampleTranslation: string;    // 例句翻译
  category: string;              // 所属分类
  emoji: string;                 // Emoji图标
  difficulty: number;            // 难度等级 (1-5)
  learned: boolean;              // 是否已学会
  reviewCount: number;           // 复习次数
  correctCount: number;          // 正确次数
  lastReviewTime?: number;       // 最后复习时间戳
}
