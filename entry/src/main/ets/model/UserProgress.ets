/**
 * 用户进度模型
 */
export interface UserProgress {
  totalWordsLearned: number;     // 总学习单词数
  streakDays: number;            // 连续学习天数
  lastStudyDate: string;         // 最后学习日期
  wordsLearnedToday: number;     // 今日学习单词数
  totalStudyTime: number;        // 总学习时间（秒）
  dailyGoal: number;             // 每日目标
  achievements: string[];        // 成就列表
  categoriesProgress: Map<string, number>; // 各分类进度
}
