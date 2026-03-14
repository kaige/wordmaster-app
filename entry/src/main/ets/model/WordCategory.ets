/**
 * 词库分类模型
 */
export interface WordCategory {
  id: string;                    // 分类唯一标识
  name: string;                  // 分类名称
  description: string;           // 分类描述
  icon: string;                  // 图标（Emoji）
  wordCount: number;             // 词汇数量
  learnedCount: number;          // 已学习数量
}
