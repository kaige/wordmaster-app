import { Word } from '../model/Word';
import { WordCategory } from '../model/WordCategory';

/**
 * 词汇数据库
 */
export class VocabularyDatabase {
  private static instance: VocabularyDatabase;
  private words: Map<string, Word> = new Map();
  private categories: WordCategory[] = [];

  private constructor() {
    this.initializeCategories();
    this.initializeWords();
  }

  public static getInstance(): VocabularyDatabase {
    if (!VocabularyDatabase.instance) {
      VocabularyDatabase.instance = new VocabularyDatabase();
    }
    return VocabularyDatabase.instance;
  }

  private initializeCategories(): void {
    this.categories = [
      {
        id: 'cet4',
        name: 'CET-4',
        description: '大学英语四级基础词汇',
        icon: '📚',
        wordCount: 30,
        learnedCount: 0
      },
      {
        id: 'cet6',
        name: 'CET-6',
        description: '大学英语六级进阶词汇',
        icon: '📖',
        wordCount: 30,
        learnedCount: 0
      },
      {
        id: 'business',
        name: '商务英语',
        description: '商务场景常用词汇',
        icon: '💼',
        wordCount: 25,
        learnedCount: 0
      },
      {
        id: 'daily',
        name: '日常生活',
        description: '日常交流必备词汇',
        icon: '🏠',
        wordCount: 25,
        learnedCount: 0
      },
      {
        id: 'academic',
        name: '学术词汇',
        description: '学术研究专业词汇',
        icon: '🎓',
        wordCount: 20,
        learnedCount: 0
      }
    ];
  }

  private initializeWords(): void {
    const wordData: Word[] = [
      // CET-4 单词
      { id: 'w001', word: 'abandon', pronunciation: '/əˈbændən/', meanings: ['放弃', '抛弃', '遗弃'], exampleSentence: 'They had to abandon their car in the snow.', exampleTranslation: '他们不得不把车遗弃在雪地里。', category: 'cet4', emoji: '🚗', difficulty: 2, learned: false, reviewCount: 0, correctCount: 0 },
      { id: 'w002', word: 'ability', pronunciation: '/əˈbɪləti/', meanings: ['能力', '才能', '本领'], exampleSentence: 'She has the ability to solve complex problems.', exampleTranslation: '她有解决复杂问题的能力。', category: 'cet4', emoji: '💪', difficulty: 1, learned: false, reviewCount: 0, correctCount: 0 },
      { id: 'w003', word: 'abroad', pronunciation: '/əˈbrɔːd/', meanings: ['在国外', '到国外'], exampleSentence: 'She went abroad to study English.', exampleTranslation: '她出国去学英语了。', category: 'cet4', emoji: '✈️', difficulty: 1, learned: false, reviewCount: 0, correctCount: 0 },
      { id: 'w004', word: 'academic', pronunciation: '/ˌækəˈdemɪk/', meanings: ['学术的', '学院的', '理论的'], exampleSentence: 'The academic year starts in September.', exampleTranslation: '学年从九月开始。', category: 'cet4', emoji: '📝', difficulty: 2, learned: false, reviewCount: 0, correctCount: 0 },
      { id: 'w005', word: 'achieve', pronunciation: '/əˈtʃiːv/', meanings: ['实现', '达到', '获得'], exampleSentence: 'You can achieve your goals with hard work.', exampleTranslation: '通过努力你可以实现目标。', category: 'cet4', emoji: '🏆', difficulty: 2, learned: false, reviewCount: 0, correctCount: 0 },
      { id: 'w006', word: 'advantage', pronunciation: '/ədˈvɑːntɪdʒ/', meanings: ['优势', '利益', '好处'], exampleSentence: 'One advantage of living in the city is convenience.', exampleTranslation: '住在城市的一个优点是方便。', category: 'cet4', emoji: '⭐', difficulty: 2, learned: false, reviewCount: 0, correctCount: 0 },
      { id: 'w007', word: 'adventure', pronunciation: '/ədˈventʃə(r)/', meanings: ['冒险', '奇遇'], exampleSentence: 'They went on a great adventure.', exampleTranslation: '他们去了一次大冒险。', category: 'cet4', emoji: '🗺️', difficulty: 2, learned: false, reviewCount: 0, correctCount: 0 },
      { id: 'w008', word: 'brilliant', pronunciation: '/ˈbrɪliənt/', meanings: ['杰出的', '精彩的', '明亮的'], exampleSentence: 'She had a brilliant idea.', exampleTranslation: '她有一个绝妙的主意。', category: 'cet4', emoji: '💡', difficulty: 2, learned: false, reviewCount: 0, correctCount: 0 },
      { id: 'w009', word: 'challenge', pronunciation: '/ˈtʃælɪndʒ/', meanings: ['挑战', '质疑'], exampleSentence: 'The new job was a big challenge for him.', exampleTranslation: '这份新工作对他来说是个大挑战。', category: 'cet4', emoji: '🎯', difficulty: 2, learned: false, reviewCount: 0, correctCount: 0 },
      { id: 'w010', word: 'climate', pronunciation: '/ˈklaɪmət/', meanings: ['气候', '风气'], exampleSentence: 'The climate here is very mild.', exampleTranslation: '这里的气候很温和。', category: 'cet4', emoji: '🌤️', difficulty: 2, learned: false, reviewCount: 0, correctCount: 0 },
      { id: 'w011', word: 'community', pronunciation: '/kəˈmjuːnəti/', meanings: ['社区', '社会', '团体'], exampleSentence: 'We need to build a strong community.', exampleTranslation: '我们需要建立一个强大的社区。', category: 'cet4', emoji: '🏘️', difficulty: 2, learned: false, reviewCount: 0, correctCount: 0 },
      { id: 'w012', word: 'concentrate', pronunciation: '/ˈkɒnsntreɪt/', meanings: ['集中', '专注'], exampleSentence: 'Please concentrate on your studies.', exampleTranslation: '请专注于你的学习。', category: 'cet4', emoji: '🧠', difficulty: 2, learned: false, reviewCount: 0, correctCount: 0 },
      { id: 'w013', word: 'confident', pronunciation: '/ˈkɒnfɪdənt/', meanings: ['自信的', '确信的'], exampleSentence: 'She is confident of passing the exam.', exampleTranslation: '她有信心通过考试。', category: 'cet4', emoji: '😊', difficulty: 2, learned: false, reviewCount: 0, correctCount: 0 },
      { id: 'w014', word: 'creative', pronunciation: '/kriˈeɪtɪv/', meanings: ['创造性的', '有创意的'], exampleSentence: 'He is a very creative artist.', exampleTranslation: '他是一位非常有创意的艺术家。', category: 'cet4', emoji: '🎨', difficulty: 2, learned: false, reviewCount: 0, correctCount: 0 },
      { id: 'w015', word: 'culture', pronunciation: '/ˈkʌltʃə(r)/', meanings: ['文化', '文明', '教养'], exampleSentence: 'Chinese culture is very rich and ancient.', exampleTranslation: '中国文化非常丰富古老。', category: 'cet4', emoji: '🏮', difficulty: 1, learned: false, reviewCount: 0, correctCount: 0 },
      { id: 'w016', word: 'dangerous', pronunciation: '/ˈdeɪndʒərəs/', meanings: ['危险的'], exampleSentence: 'It is dangerous to swim alone.', exampleTranslation: '独自游泳很危险。', category: 'cet4', emoji: '⚠️', difficulty: 1, learned: false, reviewCount: 0, correctCount: 0 },
      { id: 'w017', word: 'develop', pronunciation: '/dɪˈveləp/', meanings: ['发展', '开发', '培养'], exampleSentence: 'Reading helps develop your mind.', exampleTranslation: '阅读有助于发展思维。', category: 'cet4', emoji: '📈', difficulty: 2, learned: false, reviewCount: 0, correctCount: 0 },
      { id: 'w018', word: 'effective', pronunciation: '/ɪˈfektɪv/', meanings: ['有效的', '生效的'], exampleSentence: 'This medicine is very effective.', exampleTranslation: '这种药非常有效。', category: 'cet4', emoji: '💊', difficulty: 2, learned: false, reviewCount: 0, correctCount: 0 },
      { id: 'w019', word: 'emotion', pronunciation: '/ɪˈməʊʃn/', meanings: ['情绪', '情感'], exampleSentence: 'Music can express strong emotions.', exampleTranslation: '音乐可以表达强烈的情感。', category: 'cet4', emoji: '😢', difficulty: 2, learned: false, reviewCount: 0, correctCount: 0 },
      { id: 'w020', word: 'encourage', pronunciation: '/ɪnˈkʌrɪdʒ/', meanings: ['鼓励', '促进'], exampleSentence: 'Parents should encourage their children.', exampleTranslation: '父母应该鼓励他们的孩子。', category: 'cet4', emoji: '👏', difficulty: 2, learned: false, reviewCount: 0, correctCount: 0 },
      { id: 'w021', word: 'energy', pronunciation: '/ˈenədʒi/', meanings: ['能量', '精力'], exampleSentence: 'Solar energy is renewable.', exampleTranslation: '太阳能是可再生的。', category: 'cet4', emoji: '⚡', difficulty: 1, learned: false, reviewCount: 0, correctCount: 0 },
      { id: 'w022', word: 'environment', pronunciation: '/ɪnˈvaɪrənmənt/', meanings: ['环境', '周围'], exampleSentence: 'We must protect the environment.', exampleTranslation: '我们必须保护环境。', category: 'cet4', emoji: '🌍', difficulty: 2, learned: false, reviewCount: 0, correctCount: 0 },
      { id: 'w023', word: 'experience', pronunciation: '/ɪkˈspɪəriəns/', meanings: ['经验', '经历', '体验'], exampleSentence: 'Work experience is very important.', exampleTranslation: '工作经验很重要。', category: 'cet4', emoji: '💼', difficulty: 2, learned: false, reviewCount: 0, correctCount: 0 },
      { id: 'w024', word: 'familiar', pronunciation: '/fəˈmɪliə(r)/', meanings: ['熟悉的', '常见的'], exampleSentence: 'This street looks familiar.', exampleTranslation: '这条街看起来很熟悉。', category: 'cet4', emoji: '👀', difficulty: 2, learned: false, reviewCount: 0, correctCount: 0 },
      { id: 'w025', word: 'fantastic', pronunciation: '/fænˈtæstɪk/', meanings: ['极好的', '了不起的'], exampleSentence: 'The view is fantastic!', exampleTranslation: '这景色太棒了！', category: 'cet4', emoji: '🌟', difficulty: 2, learned: false, reviewCount: 0, correctCount: 0 },
      { id: 'w026', word: 'freedom', pronunciation: '/ˈfriːdəm/', meanings: ['自由', '自主'], exampleSentence: 'Freedom is very precious.', exampleTranslation: '自由非常珍贵。', category: 'cet4', emoji: '🕊️', difficulty: 2, learned: false, reviewCount: 0, correctCount: 0 },
      { id: 'w027', word: 'generation', pronunciation: '/ˌdʒenəˈreɪʃn/', meanings: ['一代人', '产生'], exampleSentence: 'The younger generation loves technology.', exampleTranslation: '年轻一代热爱科技。', category: 'cet4', emoji: '👨‍👩‍👧‍👦', difficulty: 2, learned: false, reviewCount: 0, correctCount: 0 },
      { id: 'w028', word: 'habit', pronunciation: '/ˈhæbɪt/', meanings: ['习惯', '习性'], exampleSentence: 'Reading is a good habit.', exampleTranslation: '阅读是个好习惯。', category: 'cet4', emoji: '📖', difficulty: 1, learned: false, reviewCount: 0, correctCount: 0 },
      { id: 'w029', word: 'imagine', pronunciation: '/ɪˈmædʒɪn/', meanings: ['想象', '设想'], exampleSentence: 'Can you imagine life without internet?', exampleTranslation: '你能想象没有网络的生活吗？', category: 'cet4', emoji: '💭', difficulty: 2, learned: false, reviewCount: 0, correctCount: 0 },
      { id: 'w030', word: 'improve', pronunciation: '/ɪmˈpruːv/', meanings: ['改善', '提高'], exampleSentence: 'You need to improve your English.', exampleTranslation: '你需要提高你的英语。', category: 'cet4', emoji: '📊', difficulty: 2, learned: false, reviewCount: 0, correctCount: 0 },

      // CET-6 单词
      { id: 'w031', word: 'abstract', pronunciation: '/ˈæbstrækt/', meanings: ['抽象的', '摘要'], exampleSentence: 'Truth is an abstract concept.', exampleTranslation: '真理是一个抽象概念。', category: 'cet6', emoji: '🎭', difficulty: 4, learned: false, reviewCount: 0, correctCount: 0 },
      { id: 'w032', word: 'accelerate', pronunciation: '/əkˈseləreɪt/', meanings: ['加速', '促进'], exampleSentence: 'The car began to accelerate.', exampleTranslation: '汽车开始加速。', category: 'cet6', emoji: '🏎️', difficulty: 3, learned: false, reviewCount: 0, correctCount: 0 },
      { id: 'w033', word: 'accommodate', pronunciation: '/əˈkɒmədeɪt/', meanings: ['容纳', '适应', '供给住宿'], exampleSentence: 'The hotel can accommodate 200 guests.', exampleTranslation: '这家酒店可容纳200位客人。', category: 'cet6', emoji: '🏨', difficulty: 4, learned: false, reviewCount: 0, correctCount: 0 },
      { id: 'w034', word: 'acknowledge', pronunciation: '/əkˈnɒlɪdʒ/', meanings: ['承认', '答谢', '告知收到'], exampleSentence: 'He acknowledged his mistake.', exampleTranslation: '他承认了自己的错误。', category: 'cet6', emoji: '✅', difficulty: 4, learned: false, reviewCount: 0, correctCount: 0 },
      { id: 'w035', word: 'acquisition', pronunciation: '/ˌækwɪˈzɪʃn/', meanings: ['获得', '收购', ' acquisitions'], exampleSentence: 'The company announced a new acquisition.', exampleTranslation: '公司宣布了一项新收购。', category: 'cet6', emoji: '🏢', difficulty: 4, learned: false, reviewCount: 0, correctCount: 0 },
      { id: 'w036', word: 'administration', pronunciation: '/ədˌmɪnɪˈstreɪʃn/', meanings: ['管理', '行政'], exampleSentence: 'The administration of the hospital is efficient.', exampleTranslation: '这家医院的行政管理很高效。', category: 'cet6', emoji: '📋', difficulty: 3, learned: false, reviewCount: 0, correctCount: 0 },
      { id: 'w037', word: 'alteration', pronunciation: '/ˌɔːltəˈreɪʃn/', meanings: ['改变', '修改'], exampleSentence: 'The plan needs some alteration.', exampleTranslation: '这个计划需要一些修改。', category: 'cet6', emoji: '🔧', difficulty: 3, learned: false, reviewCount: 0, correctCount: 0 },
      { id: 'w038', word: 'ambiguous', pronunciation: '/æmˈbɪɡjuəs/', meanings: ['模棱两可的', '含糊的'], exampleSentence: 'The message was ambiguous.', exampleTranslation: '这条信息很含糊。', category: 'cet6', emoji: '❓', difficulty: 4, learned: false, reviewCount: 0, correctCount: 0 },
      { id: 'w039', word: 'appreciate', pronunciation: '/əˈpriːʃieɪt/', meanings: ['欣赏', '感激', '增值'], exampleSentence: 'I appreciate your help.', exampleTranslation: '我感激你的帮助。', category: 'cet6', emoji: '🙏', difficulty: 3, learned: false, reviewCount: 0, correctCount: 0 },
      { id: 'w040', word: 'arbitrary', pronunciation: '/ˈɑːbɪtrəri/', meanings: ['任意的', '武断的'], exampleSentence: 'The decision seemed arbitrary.', exampleTranslation: '这个决定似乎很武断。', category: 'cet6', emoji: '🎲', difficulty: 4, learned: false, reviewCount: 0, correctCount: 0 },
      { id: 'w041', word: 'bewilder', pronunciation: '/bɪˈwɪldə(r)/', meanings: ['使迷惑', '使不知所措'], exampleSentence: 'The complex instructions bewildered me.', exampleTranslation: '复杂的说明让我困惑。', category: 'cet6', emoji: '😵', difficulty: 4, learned: false, reviewCount: 0, correctCount: 0 },
      { id: 'w042', word: 'brisk', pronunciation: '/brɪsk/', meanings: ['轻快的', '兴旺的'], exampleSentence: 'We went for a brisk walk.', exampleTranslation: '我们去轻快地散步了。', category: 'cet6', emoji: '🚶', difficulty: 4, learned: false, reviewCount: 0, correctCount: 0 },
      { id: 'w043', word: 'capability', pronunciation: '/ˌkeɪpəˈbɪləti/', meanings: ['能力', '性能'], exampleSentence: 'The system has great capability.', exampleTranslation: '这个系统有很强的能力。', category: 'cet6', emoji: '⚙️', difficulty: 3, learned: false, reviewCount: 0, correctCount: 0 },
      { id: 'w044', word: 'coincide', pronunciation: '/ˌkəʊɪnˈsaɪd/', meanings: ['同时发生', '相符'], exampleSentence: 'The events coincided perfectly.', exampleTranslation: '这些事件完全同时发生。', category: 'cet6', emoji: '🔗', difficulty: 4, learned: false, reviewCount: 0, correctCount: 0 },
      { id: 'w045', word: 'collaboration', pronunciation: '/kəˌlæbəˈreɪʃn/', meanings: ['合作', '协作'], exampleSentence: 'Success requires collaboration.', exampleTranslation: '成功需要合作。', category: 'cet6', emoji: '🤝', difficulty: 3, learned: false, reviewCount: 0, correctCount: 0 },
      { id: 'w046', word: 'commence', pronunciation: '/kəˈmens/', meanings: ['开始', '着手'], exampleSentence: 'The ceremony will commence soon.', exampleTranslation: '仪式即将开始。', category: 'cet6', emoji: '🎬', difficulty: 4, learned: false, reviewCount: 0, correctCount: 0 },
      { id: 'w047', word: 'compatible', pronunciation: '/kəmˈpætəbl/', meanings: ['兼容的', '能共处的'], exampleSentence: 'Are they compatible partners?', exampleTranslation: '他们是兼容的搭档吗？', category: 'cet6', emoji: '🔌', difficulty: 3, learned: false, reviewCount: 0, correctCount: 0 },
      { id: 'w048', word: 'compile', pronunciation: '/kəmˈpaɪl/', meanings: ['编译', '收集', '编辑'], exampleSentence: 'It takes time to compile the data.', exampleTranslation: '编译这些数据需要时间。', category: 'cet6', emoji: '💻', difficulty: 4, learned: false, reviewCount: 0, correctCount: 0 },
      { id: 'w049', word: 'complement', pronunciation: '/ˈkɒmplɪment/', meanings: ['补充', '补足'], exampleSentence: 'The two colors complement each other.', exampleTranslation: '这两种颜色互相补充。', category: 'cet6', emoji: '🎨', difficulty: 4, learned: false, reviewCount: 0, correctCount: 0 },
      { id: 'w050', word: 'compliance', pronunciation: '/kəmˈplaɪəns/', meanings: ['遵守', '服从'], exampleSentence: 'Strict compliance with rules is required.', exampleTranslation: '需要严格遵守规则。', category: 'cet6', emoji: '📜', difficulty: 4, learned: false, reviewCount: 0, correctCount: 0 },
      { id: 'w051', word: 'compulsory', pronunciation: '/kəmˈpʌlsəri/', meanings: ['义务的', '强制的'], exampleSentence: 'Education is compulsory for children.', exampleTranslation: '儿童教育是义务的。', category: 'cet6', emoji: '📚', difficulty: 4, learned: false, reviewCount: 0, correctCount: 0 },
      { id: 'w052', word: 'conceive', pronunciation: '/kənˈsiːv/', meanings: ['构想', '怀孕'], exampleSentence: 'Scientists conceived a new theory.', exampleTranslation: '科学家构想了一个新理论。', category: 'cet6', emoji: '💡', difficulty: 4, learned: false, reviewCount: 0, correctCount: 0 },
      { id: 'w053', word: 'concise', pronunciation: '/kənˈsaɪs/', meanings: ['简明的', '简洁的'], exampleSentence: 'Please be concise in your report.', exampleTranslation: '请让你的报告简明扼要。', category: 'cet6', emoji: '📝', difficulty: 3, learned: false, reviewCount: 0, correctCount: 0 },
      { id: 'w054', word: 'consensus', pronunciation: '/kənˈsensəs/', meanings: ['共识', '一致意见'], exampleSentence: 'We reached a consensus on the issue.', exampleTranslation: '我们在这个问题上达成了共识。', category: 'cet6', emoji: '🤝', difficulty: 4, learned: false, reviewCount: 0, correctCount: 0 },
      { id: 'w055', word: 'conspicuous', pronunciation: '/kənˈspɪkjuəs/', meanings: ['显眼的', '明显的'], exampleSentence: 'The mistake was conspicuous.', exampleTranslation: '这个错误很显眼。', category: 'cet6', emoji: '👁️', difficulty: 5, learned: false, reviewCount: 0, correctCount: 0 },
      { id: 'w056', word: 'constitute', pronunciation: '/ˈkɒnstɪtjuːt/', meanings: ['构成', '组成', '建立'], exampleSentence: 'Women constitute 50% of the population.', exampleTranslation: '女性占人口的50%。', category: 'cet6', emoji: '👥', difficulty: 4, learned: false, reviewCount: 0, correctCount: 0 },
      { id: 'w057', word: 'contemplate', pronunciation: '/ˈkɒntəmpleɪt/', meanings: ['沉思', '注视', '打算'], exampleSentence: 'She contemplated the beautiful sunset.', exampleTranslation: '她凝视着美丽的日落。', category: 'cet6', emoji: '🌅', difficulty: 5, learned: false, reviewCount: 0, correctCount: 0 },
      { id: 'w058', word: 'controversy', pronunciation: '/ˈkɒntrəvɜːsi/', meanings: ['争议', '辩论'], exampleSentence: 'The decision sparked controversy.', exampleTranslation: '这个决定引发了争议。', category: 'cet6', emoji: '⚖️', difficulty: 4, learned: false, reviewCount: 0, correctCount: 0 },
      { id: 'w059', word: 'convenience', pronunciation: '/kənˈviːniəns/', meanings: ['方便', '便利'], exampleSentence: 'I chose the apartment for its convenience.', exampleTranslation: '我选择这个公寓是因为它方便。', category: 'cet6', emoji: '🏠', difficulty: 3, learned: false, reviewCount: 0, correctCount: 0 },
      { id: 'w060', word: 'correspond', pronunciation: '/ˌkɒrɪˈspɒnd/', meanings: ['通信', '相符', '相应'], exampleSentence: 'Your account corresponds with our records.', exampleTranslation: '你的账户与我们的记录相符。', category: 'cet6', emoji: '📧', difficulty: 4, learned: false, reviewCount: 0, correctCount: 0 },

      // 商务英语
      { id: 'w061', word: 'agenda', pronunciation: '/əˈdʒendə/', meanings: ['议程', '日程表'], exampleSentence: 'What is on the agenda for today?', exampleTranslation: '今天的议程是什么？', category: 'business', emoji: '📋', difficulty: 2, learned: false, reviewCount: 0, correctCount: 0 },
      { id: 'w062', word: 'budget', pronunciation: '/ˈbʌdʒɪt/', meanings: ['预算', '预算案'], exampleSentence: 'We need to stick to our budget.', exampleTranslation: '我们需要遵守预算。', category: 'business', emoji: '💰', difficulty: 2, learned: false, reviewCount: 0, correctCount: 0 },
      { id: 'w063', word: 'collaborate', pronunciation: '/kəˈlæbəreɪt/', meanings: ['合作', '协作'], exampleSentence: 'We should collaborate on this project.', exampleTranslation: '我们应该在这个项目上合作。', category: 'business', emoji: '🤝', difficulty: 3, learned: false, reviewCount: 0, correctCount: 0 },
      { id: 'w064', word: 'delegate', pronunciation: '/ˈdelɪɡət/', meanings: ['代表', '委派'], exampleSentence: 'He was chosen as the delegate.', exampleTranslation: '他被选为代表。', category: 'business', emoji: '👔', difficulty: 3, learned: false, reviewCount: 0, correctCount: 0 },
      { id: 'w065', word: 'negotiate', pronunciation: '/nɪˈɡəʊʃieɪt/', meanings: ['谈判', '协商'], exampleSentence: 'We need to negotiate the price.', exampleTranslation: '我们需要协商价格。', category: 'business', emoji: '📊', difficulty: 3, learned: false, reviewCount: 0, correctCount: 0 },
      { id: 'w066', word: 'strategy', pronunciation: '/ˈstrætədʒi/', meanings: ['策略', '战略'], exampleSentence: 'We need a new marketing strategy.', exampleTranslation: '我们需要一个新的营销策略。', category: 'business', emoji: '🎯', difficulty: 3, learned: false, reviewCount: 0, correctCount: 0 },
      { id: 'w067', word: 'revenue', pronunciation: '/ˈrevənjuː/', meanings: ['收入', '收益'], exampleSentence: 'Annual revenue increased by 20%.', exampleTranslation: '年收入增长了20%。', category: 'business', emoji: '📈', difficulty: 3, learned: false, reviewCount: 0, correctCount: 0 },
      { id: 'w068', word: 'proposal', pronunciation: '/prəˈpəʊzl/', meanings: ['提议', '提案'], exampleSentence: 'She submitted a proposal to the board.', exampleTranslation: '她向董事会提交了一份提案。', category: 'business', emoji: '📄', difficulty: 2, learned: false, reviewCount: 0, correctCount: 0 },
      { id: 'w069', word: 'deadline', pronunciation: '/ˈdedlaɪn/', meanings: ['截止日期'], exampleSentence: 'We must meet the deadline.', exampleTranslation: '我们必须在截止日期前完成。', category: 'business', emoji: '⏰', difficulty: 2, learned: false, reviewCount: 0, correctCount: 0 },
      { id: 'w070', word: 'executive', pronunciation: '/ɪɡˈzekjətɪv/', meanings: ['行政的', '主管'], exampleSentence: 'The executive team made the decision.', exampleTranslation: '高管团队做出了这个决定。', category: 'business', emoji: '👔', difficulty: 2, learned: false, reviewCount: 0, correctCount: 0 },
      { id: 'w071', word: 'launch', pronunciation: '/lɔːntʃ/', meanings: ['推出', '发起'], exampleSentence: 'They will launch a new product.', exampleTranslation: '他们将推出一个新产品。', category: 'business', emoji: '🚀', difficulty: 2, learned: false, reviewCount: 0, correctCount: 0 },
      { id: 'w072', word: 'merger', pronunciation: '/ˈmɜːdʒə(r)/', meanings: ['合并', '兼并'], exampleSentence: 'The merger was approved yesterday.', exampleTranslation: '这项合并昨天被批准了。', category: 'business', emoji: '🔗', difficulty: 3, learned: false, reviewCount: 0, correctCount: 0 },
      { id: 'w073', word: 'stakeholder', pronunciation: '/ˈsteɪkhəʊldə(r)/', meanings: ['利益相关者', '股东'], exampleSentence: 'All stakeholders were invited to the meeting.', exampleTranslation: '所有利益相关者都被邀请参加会议。', category: 'business', emoji: '👥', difficulty: 3, learned: false, reviewCount: 0, correctCount: 0 },
      { id: 'w074', word: 'innovative', pronunciation: '/ˈɪnəvətɪv/', meanings: ['创新的'], exampleSentence: 'We need innovative solutions.', exampleTranslation: '我们需要创新的解决方案。', category: 'business', emoji: '💡', difficulty: 3, learned: false, reviewCount: 0, correctCount: 0 },
      { id: 'w075', word: 'investment', pronunciation: '/ɪnˈvestmənt/', meanings: ['投资'], exampleSentence: 'It was a wise investment.', exampleTranslation: '这是一项明智的投资。', category: 'business', emoji: '💵', difficulty: 2, learned: false, reviewCount: 0, correctCount: 0 },
      { id: 'w076', word: 'profit', pronunciation: '/ˈprɒfɪt/', meanings: ['利润', '益处'], exampleSentence: 'The company made a huge profit.', exampleTranslation: '公司获得了巨额利润。', category: 'business', emoji: '💲', difficulty: 1, learned: false, reviewCount: 0, correctCount: 0 },
      { id: 'w077', word: 'contract', pronunciation: '/ˈkɒntrækt/', meanings: ['合同', '合约'], exampleSentence: 'Please sign the contract.', exampleTranslation: '请签署合同。', category: 'business', emoji: '📝', difficulty: 2, learned: false, reviewCount: 0, correctCount: 0 },
      { id: 'w078', word: 'entrepreneur', pronunciation: '/ˌɒntrəprəˈnɜː(r)/', meanings: ['企业家'], exampleSentence: 'She is a successful entrepreneur.', exampleTranslation: '她是一位成功的企业家。', category: 'business', emoji: '👩‍💼', difficulty: 4, learned: false, reviewCount: 0, correctCount: 0 },
      { id: 'w079', word: 'promotion', pronunciation: '/prəˈməʊʃn/', meanings: ['晋升', '推广'], exampleSentence: 'She got a promotion last month.', exampleTranslation: '她上个月晋升了。', category: 'business', emoji: '⬆️', difficulty: 2, learned: false, reviewCount: 0, correctCount: 0 },
      { id: 'w080', word: 'client', pronunciation: '/ˈklaɪənt/', meanings: ['客户', '委托人'], exampleSentence: 'We need to satisfy our clients.', exampleTranslation: '我们需要让客户满意。', category: 'business', emoji: '🤵', difficulty: 2, learned: false, reviewCount: 0, correctCount: 0 },
      { id: 'w081', word: 'partnership', pronunciation: '/ˈpɑːtnəʃɪp/', meanings: ['合伙关系', '合作'], exampleSentence: 'We formed a strategic partnership.', exampleTranslation: '我们建立了战略合作伙伴关系。', category: 'business', emoji: '🤝', difficulty: 3, learned: false, reviewCount: 0, correctCount: 0 },
      { id: 'w082', word: 'competitive', pronunciation: '/kəmˈpetətɪv/', meanings: ['竞争的', '有竞争力的'], exampleSentence: 'Our prices are very competitive.', exampleTranslation: '我们的价格很有竞争力。', category: 'business', emoji: '🏆', difficulty: 3, learned: false, reviewCount: 0, correctCount: 0 },
      { id: 'w083', word: 'audit', pronunciation: '/ˈɔːdɪt/', meanings: ['审计', '查账'], exampleSentence: 'The annual audit begins tomorrow.', exampleTranslation: '年度审计明天开始。', category: 'business', emoji: '🔍', difficulty: 3, learned: false, reviewCount: 0, correctCount: 0 },
      { id: 'w084', word: 'assets', pronunciation: '/ˈæsets/', meanings: ['资产', '财产'], exampleSentence: 'The company has valuable assets.', exampleTranslation: '公司拥有有价值的资产。', category: 'business', emoji: '🏦', difficulty: 2, learned: false, reviewCount: 0, correctCount: 0 },
      { id: 'w085', word: 'turnover', pronunciation: '/ˈtɜːnəʊvə(r)/', meanings: ['营业额', '人员流动'], exampleSentence: 'Staff turnover is quite high.', exampleTranslation: '员工流动率很高。', category: 'business', emoji: '🔄', difficulty: 3, learned: false, reviewCount: 0, correctCount: 0 },

      // 日常生活
      { id: 'w086', word: 'breakfast', pronunciation: '/ˈbrekfəst/', meanings: ['早餐'], exampleSentence: 'I had eggs for breakfast.', exampleTranslation: '我早餐吃了鸡蛋。', category: 'daily', emoji: '🍳', difficulty: 1, learned: false, reviewCount: 0, correctCount: 0 },
      { id: 'w087', word: 'commute', pronunciation: '/kəˈmjuːt/', meanings: ['通勤', '往返'], exampleSentence: 'My daily commute takes one hour.', exampleTranslation: '我每天通勤需要一小时。', category: 'daily', emoji: '🚇', difficulty: 2, learned: false, reviewCount: 0, correctCount: 0 },
      { id: 'w088', word: 'convenient', pronunciation: '/kənˈviːniənt/', meanings: ['方便的', '便利的'], exampleSentence: 'The store is in a convenient location.', exampleTranslation: '商店位置很方便。', category: 'daily', emoji: '📍', difficulty: 2, learned: false, reviewCount: 0, correctCount: 0 },
      { id: 'w089', word: 'delivery', pronunciation: '/dɪˈlɪvəri/', meanings: ['配送', '递送'], exampleSentence: 'Free delivery is available.', exampleTranslation: '提供免费配送。', category: 'daily', emoji: '📦', difficulty: 1, learned: false, reviewCount: 0, correctCount: 0 },
      { id: 'w090', word: 'exercise', pronunciation: '/ˈeksəsaɪz/', meanings: ['锻炼', '运动'], exampleSentence: 'Regular exercise is good for health.', exampleTranslation: '经常锻炼有益健康。', category: 'daily', emoji: '🏃', difficulty: 1, learned: false, reviewCount: 0, correctCount: 0 },
      { id: 'w091', word: 'furniture', pronunciation: '/ˈfɜːnɪtʃə(r)/', meanings: ['家具'], exampleSentence: 'We need new furniture for the living room.', exampleTranslation: '我们需要为客厅添置新家具。', category: 'daily', emoji: '🛋️', difficulty: 2, learned: false, reviewCount: 0, correctCount: 0 },
      { id: 'w092', word: 'grocery', pronunciation: '/ˈɡrəʊsəri/', meanings: ['杂货', '食品店'], exampleSentence: 'I went to the grocery store.', exampleTranslation: '我去了杂货店。', category: 'daily', emoji: '🛒', difficulty: 1, learned: false, reviewCount: 0, correctCount: 0 },
      { id: 'w093', word: 'household', pronunciation: '/ˈhaʃhəʊld/', meanings: ['家庭的', '家务'], exampleSentence: 'Household chores need to be done.', exampleTranslation: '家务需要完成。', category: 'daily', emoji: '🏠', difficulty: 2, learned: false, reviewCount: 0, correctCount: 0 },
      { id: 'w094', word: 'maintenance', pronunciation: '/ˈmeɪntənəns/', meanings: ['维护', '保养'], exampleSentence: 'Car maintenance is important.', exampleTranslation: '汽车保养很重要。', category: 'daily', emoji: '🔧', difficulty: 2, learned: false, reviewCount: 0, correctCount: 0 },
      { id: 'w095', word: 'neighbor', pronunciation: '/ˈneɪbə(r)/', meanings: ['邻居'], exampleSentence: 'My neighbor is very friendly.', exampleTranslation: '我的邻居很友好。', category: 'daily', emoji: '👋', difficulty: 1, learned: false, reviewCount: 0, correctCount: 0 },
      { id: 'w096', word: 'appointment', pronunciation: '/əˈpɔɪntmənt/', meanings: ['约会', '预约'], exampleSentence: 'I have a dentist appointment tomorrow.', exampleTranslation: '我明天预约了牙医。', category: 'daily', emoji: '📅', difficulty: 2, learned: false, reviewCount: 0, correctCount: 0 },
      { id: 'w097', word: 'receipt', pronunciation: '/rɪˈsiːt/', meanings: ['收据', ' receipt'], exampleSentence: 'Please keep your receipt.', exampleTranslation: '请保留好您的收据。', category: 'daily', emoji: '🧾', difficulty: 2, learned: false, reviewCount: 0, correctCount: 0 },
      { id: 'w098', word: 'leisure', pronunciation: '/ˈleʒə(r)/', meanings: ['空闲', '闲暇'], exampleSentence: 'I enjoy reading in my leisure time.', exampleTranslation: '我喜欢在空闲时间读书。', category: 'daily', emoji: '📖', difficulty: 2, learned: false, reviewCount: 0, correctCount: 0 },
      { id: 'w099', word: 'laundry', pronunciation: '/ˈlɔːndri/', meanings: ['洗衣', '洗衣房'], exampleSentence: 'I need to do my laundry.', exampleTranslation: '我需要洗衣服。', category: 'daily', emoji: '👕', difficulty: 1, learned: false, reviewCount: 0, correctCount: 0 },
      { id: 'w100', word: 'schedule', pronunciation: '/ˈʃedjuːl/', meanings: ['时间表', '安排'], exampleSentence: 'What is your schedule for today?', exampleTranslation: '你今天的安排是什么？', category: 'daily', emoji: '📅', difficulty: 2, learned: false, reviewCount: 0, correctCount: 0 },
      { id: 'w101', word: 'bargain', pronunciation: '/ˈbɑːɡən/', meanings: ['便宜货', '讨价还价'], exampleSentence: 'I got a bargain at the sale.', exampleTranslation: '我在促销时买到了便宜货。', category: 'daily', emoji: '🏷️', difficulty: 2, learned: false, reviewCount: 0, correctCount: 0 },
      { id: 'w102', word: 'utensil', pronunciation: '/juːˈtensl/', meanings: ['器皿', '用具'], exampleSentence: 'Cooking utensils are in the drawer.', exampleTranslation: '烹饪用具在抽屉里。', category: 'daily', emoji: '🍴', difficulty: 2, learned: false, reviewCount: 0, correctCount: 0 },
      { id: 'w103', word: 'emergency', pronunciation: '/iˈmɜːdʒənsi/', meanings: ['紧急情况'], exampleSentence: 'Call 911 in an emergency.', exampleTranslation: '紧急情况请拨打911。', category: 'daily', emoji: '🚨', difficulty: 1, learned: false, reviewCount: 0, correctCount: 0 },
      { id: 'w104', word: 'celebration', pronunciation: '/ˌselɪˈbreɪʃn/', meanings: ['庆祝', '庆典'], exampleSentence: 'The birthday celebration was fun.', exampleTranslation: '生日庆祝很有趣。', category: 'daily', emoji: '🎉', difficulty: 2, learned: false, reviewCount: 0, correctCount: 0 },
      { id: 'w105', word: 'greeting', pronunciation: '/ˈɡriːtɪŋ/', meanings: ['问候', '招呼'], exampleSentence: 'He waved as a greeting.', exampleTranslation: '他挥手致意。', category: 'daily', emoji: '👋', difficulty: 1, learned: false, reviewCount: 0, correctCount: 0 },
      { id: 'w106', word: 'routine', pronunciation: '/ruːˈtiːn/', meanings: ['常规', '例行公事'], exampleSentence: 'My morning routine includes exercise.', exampleTranslation: '我的晨间例行公事包括锻炼。', category: 'daily', emoji: '🔄', difficulty: 2, learned: false, reviewCount: 0, correctCount: 0 },
      { id: 'w107', word: 'vacation', pronunciation: '/vəˈkeɪʃn/', meanings: ['假期', '度假'], exampleSentence: 'We are planning a summer vacation.', exampleTranslation: '我们正在计划暑假度假。', category: 'daily', emoji: '🏖️', difficulty: 1, learned: false, reviewCount: 0, correctCount: 0 },
      { id: 'w108', word: 'budgeting', pronunciation: '/ˈbʌdʒɪtɪŋ/', meanings: ['预算编制', '做预算'], exampleSentence: 'Budgeting helps save money.', exampleTranslation: '做预算有助于省钱。', category: 'daily', emoji: '💰', difficulty: 2, learned: false, reviewCount: 0, correctCount: 0 },
      { id: 'w109', word: 'vegetable', pronunciation: '/ˈvedʒtəbl/', meanings: ['蔬菜'], exampleSentence: 'Eat more vegetables for health.', exampleTranslation: '为了健康多吃蔬菜。', category: 'daily', emoji: '🥦', difficulty: 1, learned: false, reviewCount: 0, correctCount: 0 },
      { id: 'w110', word: 'weather', pronunciation: '/ˈweðə(r)/', meanings: ['天气'], exampleSentence: 'The weather is beautiful today.', exampleTranslation: '今天天气很好。', category: 'daily', emoji: '☀️', difficulty: 1, learned: false, reviewCount: 0, correctCount: 0 },

      // 学术词汇
      { id: 'w111', word: 'abstract', pronunciation: '/ˈæbstrækt/', meanings: ['摘要', '抽象的'], exampleSentence: 'Read the abstract first.', exampleTranslation: '先读摘要。', category: 'academic', emoji: '📄', difficulty: 3, learned: false, reviewCount: 0, correctCount: 0 },
      { id: 'w112', word: 'hypothesis', pronunciation: '/haɪˈpɒθəsɪs/', meanings: ['假设', '假说'], exampleSentence: 'We need to test the hypothesis.', exampleTranslation: '我们需要验证这个假设。', category: 'academic', emoji: '🔬', difficulty: 4, learned: false, reviewCount: 0, correctCount: 0 },
      { id: 'w113', word: 'methodology', pronunciation: '/ˌmeθəˈdɒlədʒi/', meanings: ['方法论', '方法学'], exampleSentence: 'The methodology section explains the approach.', exampleTranslation: '方法论部分解释了研究方法。', category: 'academic', emoji: '📊', difficulty: 4, learned: false, reviewCount: 0, correctCount: 0 },
      { id: 'w114', word: 'citation', pronunciation: '/saɪˈteɪʃn/', meanings: ['引用', '引证'], exampleSentence: 'Include proper citations in your paper.', exampleTranslation: '在论文中包含适当的引用。', category: 'academic', emoji: '📚', difficulty: 3, learned: false, reviewCount: 0, correctCount: 0 },
      { id: 'w115', word: 'synthesis', pronunciation: '/ˈsɪnθəsɪs/', meanings: ['综合', '合成'], exampleSentence: 'The synthesis of these ideas is innovative.', exampleTranslation: '这些想法的综合很有创新性。', category: 'academic', emoji: '🔗', difficulty: 4, learned: false, reviewCount: 0, correctCount: 0 },
      { id: 'w116', word: 'analysis', pronunciation: '/əˈnæləsɪs/', meanings: ['分析', '解析'], exampleSentence: 'The data analysis shows interesting trends.', exampleTranslation: '数据分析显示了有趣的趋势。', category: 'academic', emoji: '📈', difficulty: 3, learned: false, reviewCount: 0, correctCount: 0 },
      { id: 'w117', word: 'theoretical', pronunciation: '/ˌθɪəˈretɪkl/', meanings: ['理论的', '假设的'], exampleSentence: 'This is a theoretical framework.', exampleTranslation: '这是一个理论框架。', category: 'academic', emoji: '🎓', difficulty: 4, learned: false, reviewCount: 0, correctCount: 0 },
      { id: 'w118', word: 'quantitative', pronunciation: '/ˈkwɒntɪtətɪv/', meanings: ['定量的', '数量的'], exampleSentence: 'Quantitative research uses statistics.', exampleTranslation: '定量研究使用统计学。', category: 'academic', emoji: '🔢', difficulty: 4, learned: false, reviewCount: 0, correctCount: 0 },
      { id: 'w119', word: 'qualitative', pronunciation: '/ˈkwɒlɪtətɪv/', meanings: ['定性的', '性质的'], exampleSentence: 'Qualitative research explores meanings.', exampleTranslation: '定性研究探索含义。', category: 'academic', emoji: '💬', difficulty: 4, learned: false, reviewCount: 0, correctCount: 0 },
      { id: 'w120', word: 'empirical', pronunciation: '/ɪmˈpɪrɪkl/', meanings: ['实证的', '经验的'], exampleSentence: 'Empirical evidence supports the theory.', exampleTranslation: '实证证据支持这个理论。', category: 'academic', emoji: '🔬', difficulty: 4, learned: false, reviewCount: 0, correctCount: 0 },
      { id: 'w121', word: 'methodology', pronunciation: '/ˌmeθəˈdɒlədʒi/', meanings: ['方法论'], exampleSentence: 'Describe your methodology clearly.', exampleTranslation: '清楚描述你的方法论。', category: 'academic', emoji: '📋', difficulty: 4, learned: false, reviewCount: 0, correctCount: 0 },
      { id: 'w122', word: 'interpretation', pronunciation: '/ɪnˌtɜːprɪˈteɪʃn/', meanings: ['解释', '诠释'], exampleSentence: 'The interpretation of results is crucial.', exampleTranslation: '结果解释至关重要。', category: 'academic', emoji: '💡', difficulty: 4, learned: false, reviewCount: 0, correctCount: 0 },
      { id: 'w123', word: 'perspective', pronunciation: '/pəˈspektɪv/', meanings: ['观点', '视角'], exampleSentence: 'Consider this from a different perspective.', exampleTranslation: '从不同的角度考虑这个问题。', category: 'academic', emoji: '👁️', difficulty: 3, learned: false, reviewCount: 0, correctCount: 0 },
      { id: 'w124', word: 'literature', pronunciation: '/ˈlɪtrətʃə(r)/', meanings: ['文献', '文学'], exampleSentence: 'Review the related literature.', exampleTranslation: '回顾相关文献。', category: 'academic', emoji: '📚', difficulty: 3, learned: false, reviewCount: 0, correctCount: 0 },
      { id: 'w125', word: 'framework', pronunciation: '/ˈfreɪmwɜːk/', meanings: ['框架', '结构'], exampleSentence: 'This theory provides a framework.', exampleTranslation: '这个理论提供了一个框架。', category: 'academic', emoji: '🏗️', difficulty: 3, learned: false, reviewCount: 0, correctCount: 0 },
      { id: 'w126', word: 'paradigm', pronunciation: '/ˈpærədaɪm/', meanings: ['范例', '范式'], exampleSentence: 'A new paradigm emerged.', exampleTranslation: '新范式出现了。', category: 'academic', emoji: '🔄', difficulty: 5, learned: false, reviewCount: 0, correctCount: 0 },
      { id: 'w127', word: 'synthesis', pronunciation: '/ˈsɪnθəsɪs/', meanings: ['综合', '合成'], exampleSentence: 'The synthesis combines all findings.', exampleTranslation: '综合结合了所有发现。', category: 'academic', emoji: '🔗', difficulty: 4, learned: false, reviewCount: 0, correctCount: 0 },
      { id: 'w128', word: 'correlation', pronunciation: '/ˌkɒrəˈleɪʃn/', meanings: ['相关性', '关联'], exampleSentence: 'There is a strong correlation.', exampleTranslation: '有很强的相关性。', category: 'academic', emoji: '📊', difficulty: 4, learned: false, reviewCount: 0, correctCount: 0 },
      { id: 'w129', word: 'variable', pronunciation: '/ˈveəriəbl/', meanings: ['变量', '可变的'], exampleSentence: 'Identify the independent variable.', exampleTranslation: '确定自变量。', category: 'academic', emoji: 'x', difficulty: 3, learned: false, reviewCount: 0, correctCount: 0 },
      { id: 'w130', word: 'assessment', pronunciation: '/əˈsesmənt/', meanings: ['评估', '评价'], exampleSentence: 'The assessment shows improvement.', exampleTranslation: '评估显示有进步。', category: 'academic', emoji: '✓', difficulty: 3, learned: false, reviewCount: 0, correctCount: 0 }
    ];

    wordData.forEach(word => {
      this.words.set(word.id, word);
    });

    this.updateCategoryCounts();
  }

  private updateCategoryCounts(): void {
    this.categories.forEach(category => {
      const wordsInCategory = Array.from(this.words.values()).filter(w => w.category === category.id);
      category.wordCount = wordsInCategory.length;
    });
  }

  public getAllWords(): Word[] {
    return Array.from(this.words.values());
  }

  public getWordById(id: string): Word | undefined {
    return this.words.get(id);
  }

  public getWordsByCategory(categoryId: string): Word[] {
    return Array.from(this.words.values()).filter(word => word.category === categoryId);
  }

  public getRandomWords(count: number, category?: string): Word[] {
    let words = category ? this.getWordsByCategory(category) : this.getAllWords();
    const shuffled = [...words].sort(() => Math.random() - 0.5);
    return shuffled.slice(0, Math.min(count, shuffled.length));
  }

  public getCategories(): WordCategory[] {
    return [...this.categories];
  }

  public getCategoryById(id: string): WordCategory | undefined {
    return this.categories.find(c => c.id === id);
  }

  public updateWord(word: Word): void {
    this.words.set(word.id, word);
  }

  public getUnlearnedWords(categoryId?: string): Word[] {
    let words = categoryId ? this.getWordsByCategory(categoryId) : this.getAllWords();
    return words.filter(w => !w.learned);
  }

  public getLearningQueue(categoryId?: string): Word[] {
    let words = categoryId ? this.getWordsByCategory(categoryId) : this.getAllWords();
    return words.sort((a, b) => {
      // 优先复习不认识的单词
      if (a.reviewCount < b.reviewCount) return -1;
      if (a.reviewCount > b.reviewCount) return 1;
      // 然后按正确率排序
      const aAccuracy = a.reviewCount > 0 ? a.correctCount / a.reviewCount : 0;
      const bAccuracy = b.reviewCount > 0 ? b.correctCount / b.reviewCount : 0;
      return aAccuracy - bAccuracy;
    });
  }
}
