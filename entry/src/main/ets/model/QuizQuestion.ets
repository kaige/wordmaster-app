/**
 * 测试题目模型
 */
export interface QuizQuestion {
  word: Word;                    // 单词对象
  options: string[];             // 选项列表
  correctIndex: number;          // 正确答案索引
  selectedIndex?: number;        // 用户选择的索引
  isCorrect?: boolean;           // 是否正确
}
