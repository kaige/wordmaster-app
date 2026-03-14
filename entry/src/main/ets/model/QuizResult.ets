/**
 * 测试结果模型
 */
export interface QuizResult {
  totalQuestions: number;        // 总题数
  correctCount: number;          // 正确题数
  wrongCount: number;            // 错误题数
  accuracy: number;              // 正确率
  timeSpent: number;             // 用时（秒）
  timestamp: number;             // 测试时间戳
}
