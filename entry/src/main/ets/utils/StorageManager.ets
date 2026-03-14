import dataPreferences from '@ohos.data.preferences';
import { Word } from '../model/Word';
import { UserProgress } from '../model/UserProgress';
import { QuizResult } from '../model/QuizResult';

/**
 * 进度数据接口
 */
interface ProgressData {
  totalWordsLearned: number;
  streakDays: number;
  lastStudyDate: string;
  wordsLearnedToday: number;
  totalStudyTime: number;
  dailyGoal: number;
  achievements: string[];
  categoriesProgress?: Record<string, number>;
}

/**
 * 单词状态接口
 */
interface WordState {
  id: string;
  learned: boolean;
  reviewCount: number;
  correctCount: number;
  lastReviewTime: number;
}

/**
 * 学习统计接口
 */
interface StudyStatistics {
  todayLearned: number;
  totalLearned: number;
  streakDays: number;
  totalStudyTime: number;
  dailyGoal: number;
  goalCompleted: boolean;
}

/**
 * 存储管理器
 * 使用 HarmonyOS Preferences API 进行数据持久化
 */
export class StorageManager {
  private static instance: StorageManager;
  private preferences: dataPreferences.Preferences | null = null;
  private readonly STORE_NAME = 'wordmaster_store';
  private readonly KEY_USER_PROGRESS = 'user_progress';
  private readonly KEY_WORD_STATES = 'word_states';
  private readonly KEY_QUIZ_HISTORY = 'quiz_history';
  private readonly KEY_LEARNING_QUEUE = 'learning_queue';

  private constructor() {}

  public static getInstance(): StorageManager {
    if (!StorageManager.instance) {
      StorageManager.instance = new StorageManager();
    }
    return StorageManager.instance;
  }

  /**
   * 初始化存储
   */
  public async initialize(context: Context): Promise<void> {
    try {
      this.preferences = await dataPreferences.getPreferences(context, this.STORE_NAME);
    } catch (error) {
      console.error('Failed to initialize preferences:', error);
    }
  }

  /**
   * 保存用户进度
   */
  public async saveUserProgress(progress: UserProgress): Promise<boolean> {
    try {
      if (!this.preferences) {
        throw new Error('Preferences not initialized');
      }
      const progressData: ProgressData = {
        totalWordsLearned: progress.totalWordsLearned,
        streakDays: progress.streakDays,
        lastStudyDate: progress.lastStudyDate,
        wordsLearnedToday: progress.wordsLearnedToday,
        totalStudyTime: progress.totalStudyTime,
        dailyGoal: progress.dailyGoal,
        achievements: progress.achievements
      };
      // 处理 Map 类型
      if (progress.categoriesProgress) {
        const categoriesProgress: Record<string, number> = {};
        progress.categoriesProgress.forEach((value: number, key: string) => {
          categoriesProgress[key] = value;
        });
        progressData.categoriesProgress = categoriesProgress;
      }
      await this.preferences.put(this.KEY_USER_PROGRESS, JSON.stringify(progressData));
      await this.preferences.flush();
      return true;
    } catch (error) {
      console.error('Failed to save user progress:', error);
      return false;
    }
  }

  /**
   * 获取用户进度
   */
  public async getUserProgress(): Promise<UserProgress> {
    try {
      if (!this.preferences) {
        throw new Error('Preferences not initialized');
      }
      const data = await this.preferences.get(this.KEY_USER_PROGRESS, '');
      if (data && typeof data === "string") {
        const parsed: ProgressData = JSON.parse(data) as ProgressData;
        const categoriesProgress = new Map<string, number>();
        if (parsed.categoriesProgress) {
          Object.keys(parsed.categoriesProgress).forEach((key: string) => {
            categoriesProgress.set(key, parsed.categoriesProgress![key]);
          });
        }
        const result: UserProgress = {
          totalWordsLearned: parsed.totalWordsLearned,
          streakDays: parsed.streakDays,
          lastStudyDate: parsed.lastStudyDate,
          wordsLearnedToday: parsed.wordsLearnedToday,
          totalStudyTime: parsed.totalStudyTime,
          dailyGoal: parsed.dailyGoal,
          achievements: parsed.achievements || [],
          categoriesProgress: categoriesProgress
        };
        return result;
      }
      return this.getDefaultUserProgress();
    } catch (error) {
      console.error('Failed to get user progress:', error);
      return this.getDefaultUserProgress();
    }
  }

  /**
   * 保存单词状态
   */
  public async saveWordStates(words: Word[]): Promise<boolean> {
    try {
      if (!this.preferences) {
        throw new Error('Preferences not initialized');
      }
      const wordStates: WordState[] = [];
      for (let i = 0; i < words.length; i++) {
        const word = words[i];
        const state: WordState = {
          id: word.id,
          learned: word.learned,
          reviewCount: word.reviewCount,
          correctCount: word.correctCount,
          lastReviewTime: word.lastReviewTime ?? 0
        };
        wordStates.push(state);
      }
      await this.preferences.put(this.KEY_WORD_STATES, JSON.stringify(wordStates));
      await this.preferences.flush();
      return true;
    } catch (error) {
      console.error('Failed to save word states:', error);
      return false;
    }
  }

  /**
   * 获取单词状态
   */
  public async getWordStates(): Promise<Map<string, WordState>> {
    try {
      if (!this.preferences) {
        throw new Error('Preferences not initialized');
      }
      const data = await this.preferences.get(this.KEY_WORD_STATES, '');
      if (data && typeof data === "string") {
        const states: WordState[] = JSON.parse(data) as WordState[];
        const stateMap = new Map<string, WordState>();
        for (let i = 0; i < states.length; i++) {
          const state = states[i];
          if (state && state.id) {
            stateMap.set(state.id, state);
          }
        }
        return stateMap;
      }
      return new Map<string, WordState>();
    } catch (error) {
      console.error('Failed to get word states:', error);
      return new Map<string, WordState>();
    }
  }

  /**
   * 应用单词状态到单词列表
   */
  public async applyWordStates(words: Word[]): Promise<Word[]> {
    const states = await this.getWordStates();
    const result: Word[] = [];
    for (let i = 0; i < words.length; i++) {
      const word = words[i];
      const state = states.get(word.id);
      if (state) {
        const updatedWord: Word = {
          id: word.id,
          word: word.word,
          pronunciation: word.pronunciation,
          meanings: word.meanings,
          exampleSentence: word.exampleSentence,
          exampleTranslation: word.exampleTranslation,
          category: word.category,
          emoji: word.emoji,
          difficulty: word.difficulty,
          learned: state.learned,
          reviewCount: state.reviewCount,
          correctCount: state.correctCount,
          lastReviewTime: state.lastReviewTime
        };
        result.push(updatedWord);
      } else {
        result.push(word);
      }
    }
    return result;
  }

  /**
   * 保存测试历史
   */
  public async saveQuizResult(result: QuizResult): Promise<boolean> {
    try {
      if (!this.preferences) {
        throw new Error('Preferences not initialized');
      }
      const historyData = await this.preferences.get(this.KEY_QUIZ_HISTORY, '[]');
      let history: QuizResult[] = [];
      if (typeof historyData === "string") {
        history = JSON.parse(historyData) as QuizResult[];
      }
      history.push(result);
      // 只保留最近50条记录
      if (history.length > 50) {
        history = history.slice(-50);
      }
      await this.preferences.put(this.KEY_QUIZ_HISTORY, JSON.stringify(history));
      await this.preferences.flush();
      return true;
    } catch (error) {
      console.error('Failed to save quiz result:', error);
      return false;
    }
  }

  /**
   * 获取测试历史
   */
  public async getQuizHistory(): Promise<QuizResult[]> {
    try {
      if (!this.preferences) {
        throw new Error('Preferences not initialized');
      }
      const data = await this.preferences.get(this.KEY_QUIZ_HISTORY, '[]');
      if (data && typeof data === "string") {
        return JSON.parse(data) as QuizResult[];
      }
      return [];
    } catch (error) {
      console.error('Failed to get quiz history:', error);
      return [];
    }
  }

  /**
   * 清除所有数据
   */
  public async clearAllData(): Promise<boolean> {
    try {
      if (!this.preferences) {
        throw new Error('Preferences not initialized');
      }
      await this.preferences.clear();
      await this.preferences.flush();
      return true;
    } catch (error) {
      console.error('Failed to clear all data:', error);
      return false;
    }
  }

  /**
   * 获取默认用户进度
   */
  private getDefaultUserProgress(): UserProgress {
    return {
      totalWordsLearned: 0,
      streakDays: 0,
      lastStudyDate: '',
      wordsLearnedToday: 0,
      totalStudyTime: 0,
      dailyGoal: 20,
      achievements: [],
      categoriesProgress: new Map()
    };
  }

  /**
   * 更新每日学习进度
   */
  public async updateDailyProgress(wordsLearned: number): Promise<UserProgress> {
    const progress = await this.getUserProgress();
    const today = new Date().toDateString();

    if (progress.lastStudyDate !== today) {
      // 新的一天
      const yesterday = new Date();
      yesterday.setDate(yesterday.getDate() - 1);
      const yesterdayString = yesterday.toDateString();

      if (progress.lastStudyDate === yesterdayString) {
        // 连续学习
        progress.streakDays++;
      } else {
        // 中断了
        progress.streakDays = 1;
      }
      progress.wordsLearnedToday = 0;
      progress.lastStudyDate = today;
    }

    progress.wordsLearnedToday += wordsLearned;
    progress.totalWordsLearned += wordsLearned;

    await this.saveUserProgress(progress);
    return progress;
  }

  /**
   * 更新学习时间
   */
  public async addStudyTime(seconds: number): Promise<void> {
    const progress = await this.getUserProgress();
    progress.totalStudyTime += seconds;
    await this.saveUserProgress(progress);
  }

  /**
   * 检查是否完成每日目标
   */
  public async checkDailyGoal(): Promise<boolean> {
    const progress = await this.getUserProgress();
    return progress.wordsLearnedToday >= progress.dailyGoal;
  }

  /**
   * 设置每日目标
   */
  public async setDailyGoal(goal: number): Promise<boolean> {
    try {
      const progress = await this.getUserProgress();
      progress.dailyGoal = goal;
      return await this.saveUserProgress(progress);
    } catch (error) {
      console.error('Failed to set daily goal:', error);
      return false;
    }
  }

  /**
   * 获取学习统计
   */
  public async getStudyStatistics(): Promise<StudyStatistics> {
    const progress = await this.getUserProgress();
    const result: StudyStatistics = {
      todayLearned: progress.wordsLearnedToday,
      totalLearned: progress.totalWordsLearned,
      streakDays: progress.streakDays,
      totalStudyTime: progress.totalStudyTime,
      dailyGoal: progress.dailyGoal,
      goalCompleted: progress.wordsLearnedToday >= progress.dailyGoal
    };
    return result;
  }
}
