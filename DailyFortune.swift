import SwiftUI
import AppKit

// MARK: - 签文数据模型
struct F: Identifiable {
    let id = UUID()
    let level: String
    let good: String
    let bad: String
    let lucky: String
    let time: String
    let text: String
    init(_ level: String, _ good: String, _ bad: String,
         _ lucky: String, _ time: String, _ text: String) {
        self.level = level; self.good = good; self.bad = bad
        self.lucky = lucky; self.time = time; self.text = text
    }
}

// MARK: - 签文库（101 条）
enum FortuneDB {
    static let all: [F] = [
        F("大吉", "重构、上线、提需求加薪", "阅读祖传代码", "Rust", "下午三点", "今日代码一遍过，编译零警告。如有 bug，必是猪队友所为。"),
        F("大吉", "合并分支、写文档、早下班", "碰生产数据库", "机械键盘", "傍晚六点整", "需求清晰，产品讲人话，测试不甩锅。珍惜，此乃百年一遇之吉日。"),
        F("大吉", "发版、写技术方案、汇报", "接陌生需求", "双显示器", "上午十点", "今日思路如开光，难题皆迎刃而解。趁手感正热，多写两行。"),
        F("大吉", "面试、谈薪、跳槽", "裸辞", "Offer", "全天皆吉", "贵人在侧，HR 不压价，面试官频频点头。该出手时就出手。"),
        F("大吉", "开源、写博客、分享", "删除已发内容", "GitHub Star", "深夜灵感时", "今日所写，皆可传世。代码优雅，注释清晰，后人读之落泪。"),
        F("大吉", "升级依赖、清技术债", "周五动手", "绿色的 CI", "周一清晨", "积压已久之债，今日宜还。还完一身轻，跑测全飘绿。"),
        F("大吉", "压测、调优、上指标", "过早优化", "火焰图", "午后", "瓶颈自现，QPS 翻番。今日你与性能，双向奔赴。"),
        F("大吉", "对账、核数、写报表", "四舍五入", "BigDecimal", "月初", "今日账目分毫不差，对账三层皆通。财务对你竖大拇指。"),
        F("大吉", "画架构图、定方案", "过度设计", "白板", "晨会后", "今日高屋建瓴，方案落地有声。架构师之路，始于足下。"),
        F("大吉", "带薪学习、考证", "假装很忙", "一杯好咖啡", "摸鱼时段", "今日宜偷师，新框架一学就会。技多不压身，学费老板出。"),
        F("中吉", "写单元测试、Code Review", "周五下午发版", "Go", "上午", "今日宜稳扎稳打，不宜浪。能跑的代码别乱动。"),
        F("中吉", "摸鱼、学习新框架", "开会、估工时", "无线耳机", "午饭后", "老板今日心情尚可，可适度划水，但勿太嚣张。"),
        F("中吉", "调 bug、查日志", "甩锅给环境", "grep", "下午", "今日 bug 虽多，皆有迹可循。耐心查，必有所获。"),
        F("中吉", "接需求、排期", "承诺工期", "番茄钟", "周二", "今日宜接活，但开口要留余地。工期报三天，心里想一周。"),
        F("中吉", "重命名变量、整理代码", "大改架构", "格式化快捷键", "零碎时间", "今日宜小修小补，积小胜为大胜。变量名好了，世界都清爽。"),
        F("中吉", "配环境、装工具", "升级系统", "Docker", "项目启动时", "今日工具皆顺手，环境一次配成。但系统更新，且再等等。"),
        F("中吉", "画原型、写 PRD 反馈", "和产品吵架", "便利贴", "评审会前", "今日宜沟通，少抬杠多记录。需求这东西，吵赢了也得做。"),
        F("中吉", "读源码、学原理", "造轮子", "调试器", "安静的午后", "今日宜深读，源码之中自有黄金屋。但轮子已有，何必重造。"),
        F("中吉", "写定时任务、跑批", "凌晨上线", "XXL-JOB", "低峰期", "今日批处理顺畅，数据如期而至。但定时别设半夜，留人一条生路。"),
        F("中吉", "对接第三方、读文档", "轻信对方文档", "Postman", "上午", "今日联调尚顺，但对方文档，信三分即可，其余靠抓包。"),
        F("小吉", "清理 TODO、关无用分支", "相信「这个改动很简单」", "橡皮鸭", "周三", "今日平稳，无大喜亦无大悲。改一行，测三遍。"),
        F("小吉", "补注释、写 README", "承诺「明天就好」", "Markdown", "下班前一小时", "今日宜收尾，把烂摊子稍微捋一捋。注释这东西，写给三月后的自己。"),
        F("小吉", "喝水、起身、活动颈椎", "久坐不动", "升降桌", "每个整点", "今日代码可缓，身体不可缓。起来走两步，腰还是自己的。"),
        F("小吉", "整理桌面、清缓存", "清错目录", "清理软件", "午休", "今日宜断舍离，磁盘清爽人也清爽。但删除前，看清路径。"),
        F("小吉", "回邮件、清消息", "已读乱回", "免打扰模式", "固定时段", "今日宜处理杂务，集中清空收件箱。但已读之前，先想清楚。"),
        F("小吉", "学一个小技巧、记笔记", "收藏即学会", "笔记软件", "碎片时间", "今日宜积累，一个快捷键也是进步。但收藏夹的灰，该掸掸了。"),
        F("小吉", "跑通 demo、验证想法", "直接上生产", "沙盒环境", "任意", "今日小试牛刀，demo 跑通即可。生产环境，且容它再等等。"),
        F("小吉", "画流程图、理逻辑", "边想边写", "纸和笔", "动手之前", "今日宜先谋后动，想清楚再敲键盘。磨刀不误砍柴工。"),
        F("小吉", "小步提交、勤 push", "攒一周一起交", "Git", "每完成一点", "今日宜勤提交，commit 小而美。攒太多，冲突让你怀疑人生。"),
        F("小吉", "复盘、写周报", "夸大其词", "模板", "周五", "今日宜总结，做了多少写多少。周报这东西，真诚最省事。"),
        F("末吉", "备份、写注释", "手贱优化", "Java（稳，但啰嗦）", "全天", "平淡是福。今日只求不出事，别问，问就是还在测。"),
        F("末吉", "装死、低调", "主动揽活", "耳机（戴上即隐身）", "危险时刻", "今日宜苟，不求有功，但求无过。低头写代码，谁也别惹。"),
        F("末吉", "加注释 // TODO", "真的去做 TODO", "明天的自己", "任意", "今日能拖则拖，TODO 之美，在于永远是未来时。"),
        F("末吉", "复制粘贴、缝合", "原创", "Stack Overflow", "赶工时", "今日宜借鉴，前人代码，拿来即用。但版权注释，记得留着。"),
        F("末吉", "摸鱼、养生", "卷", "保温杯", "全天", "今日宜慢，活是干不完的，命是自己的。该摸就摸。"),
        F("末吉", "等别人先动手", "第一个吃螃蟹", "观望", "需求不明时", "今日宜观望，让子弹飞一会儿。需求这东西，过两天可能就没了。"),
        F("末吉", "保存进度、随时跑路", "通宵", "Ctrl+S", "任意", "今日宜常存档，灵感与代码，皆怕断电。存了再说。"),
        F("末吉", "喝热水、深呼吸", "和测试对线", "佛经一卷", "被提 bug 时", "今日心要静，bug 是改不完的，气大伤身。深呼吸，它也是工作。"),
        F("末吉", "写最小可用版本", "追求完美", "MVP", "deadline 前", "今日宜将就，能用就行，先上了再说。完美主义，留给下个版本。"),
        F("末吉", "假装在思考", "暴露不会", "严肃的表情", "被问到时", "今日宜沉吟，「让我想想」是程序员最高级的防御。"),
        F("凶", "多喝热水、提前下班", "上线、改配置、回复「应该没问题」", "无，今日皆凶", "无吉时", "水逆当头。今日所写之 bug，明日皆成你的工单。建议假装没看见。"),
        F("凶", "甩锅、装死", "碰任何线上服务", "离职信（草稿即可）", "未时大凶", "prod 在燃烧，日志在说谎，监控在沉默。今日，建议明天再说。"),
        F("凶", "回滚、止损", "继续修补", "上一个版本", "发现问题后立刻", "今日改一处崩三处。与其缝缝补补，不如壮士断腕，先回滚保命。"),
        F("凶", "备份再备份", "DROP、DELETE、TRUNCATE", "WHERE 子句", "全天", "今日手抖之相。执行 SQL 前，先看三遍 WHERE，再看三遍。"),
        F("凶", "闭口、少说话", "在群里逞强", "沉默", "全天", "今日言多必失。「这个我熟」四字一出，后患无穷。"),
        F("凶", "检查依赖、锁版本", "npm install、升级包", "package-lock", "全天", "今日依赖地狱开门。一个 install，半天构建不过。锁住，别动。"),
        F("凶", "看文档、再确认", "凭记忆写 API", "官方文档", "全天", "今日记忆不可信。你以为的参数顺序，往往是反的。"),
        F("凶", "早睡、养精蓄锐", "通宵 debug", "枕头", "夜晚", "今日越查越乱，越改越错。最大的 bug，是没睡够的你。回去睡。"),
        F("凶", "求助、结对", "独自硬刚", "同事的脑子", "卡住超过一小时", "今日独木难支。卡了一小时还没动静，开口问，比死磕体面。"),
        F("凶", "延期、谈判", "硬接需求", "一个合理的借口", "排期会", "今日不宜逞能。明知做不完还点头，是给未来的自己挖坑。"),
        F("大凶", "祈祷、回滚、跑路", "一切操作", "运维的电话", "无", "rm -rf 一时爽……今日切记，三思而后敲回车。删库需谨慎，跑路要趁早。"),
        F("大凶", "立刻停手、找人", "自己想办法补救", "老板还没醒", "无", "今日大凶。你碰的每一行，都在加速事故。放下键盘，举起双手。"),
        F("大凶", "承认错误、诚恳", "掩盖、甩锅", "一句对不起", "无", "纸包不住火，日志藏不住锅。今日宜坦白，从宽处理总好过被查出来。"),
        F("末吉", "写测试用例", "线上验证", "覆盖率报告", "提测前", "今日宜测，测试用例多写一条，半夜电话少接一个。"),
        F("中吉", "优化 SQL、加索引", "全表扫描", "EXPLAIN", "低峰期", "今日宜调优，一个索引救活一张表。但加之前，先 EXPLAIN。"),
        F("小吉", "配置告警、加监控", "裸奔上线", "Grafana", "上线前", "今日宜布防，监控告警齐全，半夜才睡得安稳。"),
        F("中吉", "拆分服务、解耦", "为拆而拆", "清晰的边界", "架构评审", "今日宜解耦，但别拆得太碎。微服务一时爽，分布式火葬场。"),
        F("大吉", "提交简历、刷题", "投递即焦虑", "一道做出来的算法题", "晚上", "今日宜进取，刷题手感正佳，简历一投一个准。机会留给准备好的人。"),
        F("凶", "按兵不动", "周五五点提交", "周一早上", "全天", "今日忌发版。周五一上线，周末全报销。代码且攥着，下周一再说。"),
        F("中吉", "画时序图、理调用链", "脑内编译", "draw.io", "理逻辑时", "今日宜可视化，复杂调用画出来，逻辑漏洞无所遁形。"),
        F("小吉", "统一代码风格", "风格大战", "Prettier", "提交前", "今日宜规范，但别为缩进吵架。交给格式化工具，省心省命。"),
        F("末吉", "先吃饭再说", "饿着肝代码", "一顿热饭", "饭点", "今日宜进食。饿着写的代码，bug 都带着怨气。先填饱肚子。"),
        F("中吉", "灰度发布、小流量验证", "全量上线", "开关配置", "上线时", "今日宜稳进，先放 1% 流量试试水。全量这事，急不得。"),
        F("大吉", "解决疑难杂症", "得意忘形", "灵光一现", "百思不解之后", "今日福至心灵，困扰多日之 bug 豁然开朗。原来是少了个分号。"),
        F("凶", "清醒、警惕", "复制陌生命令到终端", "看清每个参数", "全天", "今日忌手快。网上抄来的命令，先看懂再敲。sudo 之后，皆是深渊。"),
        F("小吉", "学英语、读英文文档", "全靠翻译", "原版文档", "安静时", "今日宜啃原文，一手信息最准。机翻虽快，常把你带沟里。"),
        F("末吉", "保持现状", "重写", "祖传代码的稳定", "全天", "今日忌重写。「我上我能行」是巨坑开端。能跑的屎山，也是山。"),
        F("中吉", "做技术调研、对比方案", "拍脑袋选型", "对比表格", "决策前", "今日宜调研，多看几家再下手。选型一时爽，踩坑两行泪。"),
        F("大吉", "团队协作、结对编程", "单打独斗", "靠谱的搭档", "全天", "今日宜协作，三个臭皮匠，赛过你硬刚。众人拾柴火焰高。"),
        F("凶", "检查网络、看监控", "怀疑自己代码", "运维的确认", "服务异常时", "今日玄学之日。代码没动却报错，多半是网络或环境。先别自我怀疑。"),
        F("小吉", "整理需求文档", "口头需求", "白纸黑字", "接活时", "今日宜留痕，需求务必落文字。口说无凭，到时背锅的是你。"),
        F("中吉", "封装工具类、抽公共方法", "到处复制粘贴", "DRY 原则", "重构时", "今日宜抽象，重复代码收一收。改一处胜过改十处。"),
        F("末吉", "忍一时风平浪静", "当场发作", "深呼吸", "评审被怼时", "今日宜忍，需求改八遍也得改。怒火攻心，伤的是自己。"),
        F("大吉", "涨薪谈判、述职", "妄自菲薄", "你的业绩数据", "绩效面谈", "今日宜自荐，做了的功劳要敢讲。会哭的孩子有奶吃。"),
        F("凶", "等等再说", "在不熟的系统上动手", "原作者", "全天", "今日忌乱碰。不懂的系统，每一行都是雷。找原作者，或者别碰。"),
        F("小吉", "做做小优化", "惊动大盘", "局部改进", "空闲时", "今日宜微调，小步快跑不出错。大动作，留给精力充沛的明天。"),
        F("中吉", "写脚本自动化", "重复劳动", "Shell", "发现重复时", "今日宜偷懒，能脚本搞定的，绝不手动第二次。懒，是程序员的美德。"),
        F("末吉", "摆烂式专注", "既要又要", "单线程的心", "全天", "今日宜专一，一次干好一件事。多线程的脑子，最后全是死锁。"),
        F("大吉", "攻克核心模块", "虎头蛇尾", "心流", "精力最佳时", "今日状态封神，硬骨头一举拿下。趁势而为，莫负好光阴。"),
        F("凶", "停下来喘口气", "连续作战", "一个午觉", "疲惫时", "今日油尽灯枯之相。强撑写出的代码，明天还得重写。歇会儿。"),
        F("小吉", "复习八股、过知识点", "临时抱佛脚", "思维导图", "面试季", "今日宜温故，HashMap 再看一遍也不亏。基础扎实，面试不慌。"),
        F("中吉", "做压力测试", "想当然估容量", "JMeter", "上线前", "今日宜验证，扛不扛得住，压一压便知。别拿生产当测试。"),
        F("末吉", "先记下来再说", "指望脑子", "待办清单", "灵感来时", "今日记性靠不住，好想法稍纵即逝。随手记，胜过事后悔。"),
        F("大吉", "上线大版本", "临阵慌乱", "完备的回滚预案", "准备充分时", "今日宜决战，预案齐备，万事俱备。放手一搏，旗开得胜。"),
        F("凶", "先冷静，列清单", "病急乱投医", "系统性排查", "事故时", "今日越慌越乱。线上出事，先深呼吸，按顺序查，别乱点一气。"),
        F("小吉", "读读别人的好代码", "闭门造车", "优秀开源项目", "提升时", "今日宜取经，看高手怎么写，胜过自己瞎琢磨一周。"),
        F("中吉", "和产品对齐目标", "埋头猛干错方向", "一次有效沟通", "动工前", "今日宜对齐，方向错了，跑得越快越惨。先问清楚再动手。"),
        F("末吉", "维持基本运转", "搞大新闻", "稳定压倒一切", "全天", "今日宜守成，别折腾。能稳稳跑一天，就是胜利。"),
        F("大吉", "拿下 Offer、入职", "得意忘形", "新的开始", "良辰吉日", "今日大吉，前程似锦。新东家、新平台，正是大展拳脚之时。"),
        F("凶", "远离生产、写写文档", "手痒改代码", "只读权限", "状态差时", "今日手感全无，写啥啥错。给自己设个只读模式，写写文档保平安。"),
        F("小吉", "给变量起个好名字", "a、b、temp、data2", "清晰的命名", "写代码时", "今日宜正名。一个好名字，省下后人无数猜测。命名是门艺术。"),
        F("中吉", "分析日志、定位根因", "治标不治本", "完整的堆栈", "排查时", "今日宜深挖，找到根因再动手。头痛医头，明天还会痛。"),
        F("末吉", "今天就到这吧", "再写一行就好", "准时的下班铃", "该走的时候", "今日宜知足。「再写一行」是加班的开始。见好就收，明天再战。"),
        F("大吉", "分享技术、做内部讲座", "藏私", "满满的会议室", "分享时", "今日宜传道，教会别人，自己理解更深。影响力悄然生长。"),
        F("凶", "按流程走、走审批", "图省事跳步骤", "规范的流程", "全天", "今日忌侥幸。省下的每一步流程，都会变成事后的事故报告。"),
        F("小吉", "喝杯咖啡再开始", "硬着头皮干", "咖啡因", "早晨", "今日宜热身，一杯咖啡下肚，状态徐徐而来。急不得。"),
        F("中吉", "梳理技术文档", "文档与代码两张皮", "同步更新", "版本收尾", "今日宜归档，文档跟上代码，后人少走弯路。也包括三月后的你。"),
        F("末吉", "接受不完美", "钻牛角尖", "放过自己", "卡死时", "今日宜释怀。有些 bug 今天就是不让你赢，绕过去，明天它自己好了。"),
        F("大吉", "启动新项目", "地基没打好就盖楼", "清晰的规划", "开局", "今日宜开新篇，万事开头难，但你今日开头顺。好的开始是成功一半。"),
        F("凶", "保命要紧", "在故障时甩锅吵架", "先解决问题", "事故现场", "今日忌内讧。火还烧着呢，先灭火，复盘甩锅是明天的事。"),
        F("小吉", "做个小工具自用", "过度工程", "够用就好", "业余时间", "今日宜动手，一个趁手的小工具，幸福感拉满。比如，一个抽签 app。"),
    ]

    // 按日期固定种子，当天默认签一整天不变
    static func today() -> F {
        let f = DateFormatter(); f.dateFormat = "yyyyMMdd"
        let seed = Int(f.string(from: Date())) ?? 0
        return all[seed % all.count]
    }

    static func random() -> F { all.randomElement()! }
}

// MARK: - 等级配色
extension F {
    var color: Color {
        switch level {
        case "大吉": return Color(red: 0.85, green: 0.18, blue: 0.18)
        case "中吉": return Color(red: 0.90, green: 0.45, blue: 0.10)
        case "小吉": return Color(red: 0.85, green: 0.65, blue: 0.10)
        case "末吉": return Color(red: 0.45, green: 0.50, blue: 0.55)
        case "凶":   return Color(red: 0.30, green: 0.35, blue: 0.45)
        case "大凶": return Color(red: 0.10, green: 0.12, blue: 0.15)
        default:     return .gray
        }
    }
    var emoji: String {
        switch level {
        case "大吉": return "🎴"
        case "中吉": return "🀄"
        case "小吉": return "🎐"
        case "末吉": return "🍃"
        case "凶":   return "⚠️"
        case "大凶": return "💀"
        default:     return "🔮"
        }
    }
}

// MARK: - 签文卡片
struct FortuneCard: View {
    let fortune: F
    let isToday: Bool
    let drawCount: Int
    let onDraw: () -> Void

    var body: some View {
        VStack(spacing: 0) {
            VStack(spacing: 6) {
                Text(isToday ? "今日运势" : "再抽一签")
                    .font(.caption).foregroundColor(.white.opacity(0.85))
                Text("\(fortune.emoji) \(fortune.level)")
                    .font(.system(size: 34, weight: .heavy))
                    .foregroundColor(.white)
            }
            .frame(maxWidth: .infinity)
            .padding(.vertical, 22)
            .background(fortune.color)

            VStack(alignment: .leading, spacing: 14) {
                Text(fortune.text)
                    .font(.system(size: 15, weight: .medium))
                    .foregroundColor(.primary)
                    .fixedSize(horizontal: false, vertical: true)
                    .padding(.top, 4)

                Divider()

                row("宜", fortune.good, .green)
                row("忌", fortune.bad, .red)
                row("幸运", fortune.lucky, .orange)
                row("吉时", fortune.time, .blue)
            }
            .padding(18)

            Divider()

            HStack {
                if drawCount > 0 {
                    Text("已重抽 \(drawCount) 次")
                        .font(.caption2).foregroundColor(.secondary)
                }
                Spacer()
                Button(action: onDraw) {
                    Text("🎲 再抽一次")
                        .font(.system(size: 13, weight: .semibold))
                }
                .buttonStyle(.borderedProminent)
                .tint(fortune.color)
            }
            .padding(.horizontal, 18)
            .padding(.vertical, 12)
        }
        .frame(width: 300)
    }

    func row(_ key: String, _ value: String, _ tint: Color) -> some View {
        HStack(alignment: .top, spacing: 10) {
            Text(key)
                .font(.system(size: 12, weight: .bold))
                .foregroundColor(.white)
                .frame(width: 34, height: 22)
                .background(tint.opacity(0.85), in: RoundedRectangle(cornerRadius: 6))
            Text(value)
                .font(.system(size: 13))
                .foregroundColor(.primary)
                .fixedSize(horizontal: false, vertical: true)
            Spacer(minLength: 0)
        }
    }
}

// MARK: - 状态
final class FortuneState: ObservableObject {
    @Published var current: F = FortuneDB.today()
    @Published var isToday: Bool = true
    @Published var drawCount: Int = 0

    func reset() {
        current = FortuneDB.today()
        isToday = true
        drawCount = 0
    }

    func drawAgain() {
        current = FortuneDB.random()
        isToday = false
        drawCount += 1
    }
}

struct PopoverRoot: View {
    @ObservedObject var state: FortuneState
    var body: some View {
        FortuneCard(fortune: state.current,
                    isToday: state.isToday,
                    drawCount: state.drawCount,
                    onDraw: { state.drawAgain() })
    }
}

// MARK: - App 入口
@main
struct FortuneApp: App {
    @NSApplicationDelegateAdaptor(AppDelegate.self) var delegate
    var body: some Scene { Settings { EmptyView() } }
}

final class AppDelegate: NSObject, NSApplicationDelegate {
    let state = FortuneState()
    var statusItem: NSStatusItem?
    var popover: NSPopover?

    func applicationDidFinishLaunching(_ n: Notification) {
        NSApp.setActivationPolicy(.accessory)

        let pop = NSPopover()
        pop.behavior = .transient
        pop.contentSize = NSSize(width: 300, height: 420)
        pop.contentViewController = NSHostingController(rootView: PopoverRoot(state: state))
        self.popover = pop

        let item = NSStatusBar.system.statusItem(withLength: NSStatusItem.variableLength)
        item.button?.title = "🔮 \(FortuneDB.today().level)"
        item.button?.action = #selector(togglePopover(_:))
        item.button?.target = self
        self.statusItem = item
    }

    @objc func togglePopover(_ sender: Any?) {
        guard let pop = popover, let button = statusItem?.button else { return }
        if pop.isShown {
            pop.close()
        } else {
            state.reset()
            statusItem?.button?.title = "🔮 \(FortuneDB.today().level)"
            pop.show(relativeTo: button.bounds, of: button, preferredEdge: .minY)
            pop.contentViewController?.view.window?.makeKey()
        }
    }
}
