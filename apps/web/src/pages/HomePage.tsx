import {
  ArrowRight,
  CalendarDays,
  HeartHandshake,
  MessageCircleMore,
  Newspaper,
  Search,
  ShieldCheck,
  Sparkles,
  UserRoundPen,
  Users,
} from "lucide-react";
import { Link } from "react-router-dom";
import { MemberCard } from "../components/MemberCard";
import { QuickSearch } from "../components/QuickSearch";
import { SectionHeading } from "../components/SectionHeading";
import { members } from "../data/members";
import { activities, classroomArticles, moments } from "../data/portalContent";

const services = [
  { icon: Search, title: "找对象", text: "按城市、年龄和交往目标，寻找愿意认真认识的人。", to: "/find", tone: "red" },
  { icon: Sparkles, title: "智能牵线", text: "选择心仪对象后，先和 TA 的 AI 分身安心聊聊。", to: "/matchmaking", tone: "blue" },
  { icon: MessageCircleMore, title: "我的消息", text: "查看聊天申请、系统通知和已经开启的真人聊天。", to: "/messages", tone: "green" },
  { icon: Users, title: "生活动态", text: "从日常照片和分享中，更自然地了解一个人。", to: "/moments", tone: "yellow" },
  { icon: CalendarDays, title: "线下活动", text: "参加人数适中、地点公开的同城交友活动。", to: "/activities", tone: "orange" },
  { icon: UserRoundPen, title: "完善资料", text: "建立完整婚恋档案，让合适的人更容易认识你。", to: "/onboarding", tone: "rose" },
];

export function HomePage() {
  return (
    <>
      <section className="home-hero">
        <img
          className="home-hero__image"
          src="/images/hero-v2.jpg"
          alt="两位中年人在公园里轻松交谈的生活场景"
          fetchPriority="high"
        />
        <div className="home-hero__shade" />
        <div className="shell home-hero__content">
          <p className="home-hero__kicker">面向认真交往人群的婚恋联系平台</p>
          <h1>认真认识，安心交往</h1>
          <p>不必急着开场。先看看真实资料，选择你愿意了解的人，再决定下一步。</p>
          <div className="home-hero__actions">
            <Link className="button button--primary button--large" to="/find">寻找合适对象<ArrowRight size={21} /></Link>
            <Link className="button button--light button--large" to="/onboarding">免费加入</Link>
          </div>
          <ul className="trust-inline" aria-label="平台保障">
            <li><ShieldCheck />资料审核</li>
            <li><ShieldCheck />隐私保护</li>
            <li><ShieldCheck />双方同意后聊天</li>
          </ul>
        </div>
      </section>

      <section className="search-band" aria-labelledby="quick-search-title">
        <div className="shell">
          <div className="search-band__title">
            <span>从合适的条件开始</span>
            <h2 id="quick-search-title">快速找对象</h2>
          </div>
          <QuickSearch />
        </div>
      </section>

      <section className="section shell">
        <SectionHeading
          eyebrow="同城推荐"
          title="看看身边愿意认真认识的人"
          description="以下均为首版演示资料。正式上线后，只展示审核通过并允许公开的信息。"
          actionLabel="进入匹配大厅"
          actionTo="/find"
        />
        <div className="member-grid">
          {members.slice(0, 8).map((member) => <MemberCard key={member.id} member={member} />)}
        </div>
      </section>

      <section className="section section--tinted">
        <div className="shell">
          <SectionHeading
            eyebrow="今日推荐"
            title="有共同点，更容易把话聊下去"
            description="推荐只说明对你有帮助的共同点，不公开内部判断过程。"
          />
          <div className="recommendation-rail">
            <MemberCard member={members[0]} recommendation="你们都重视稳定沟通，也喜欢安静、有规律的生活。" />
            <MemberCard member={members[2]} recommendation="你们都希望认真交往，对个人空间和相互回应的看法接近。" />
            <MemberCard member={members[4]} recommendation="你们对家庭责任的看法相近，也愿意在相处中多商量。" />
          </div>
        </div>
      </section>

      <section className="section shell">
        <SectionHeading eyebrow="主要服务" title="你要做的事情，都在这里" description="每个入口只解决一件事，操作简单，随时可以返回。" />
        <div className="service-index">
          {services.map(({ icon: Icon, title, text, to, tone }, index) => (
            <Link className={`service-row service-row--${tone}`} to={to} key={title}>
              <span className="service-row__number">{String(index + 1).padStart(2, "0")}</span>
              <span className="service-row__icon"><Icon /></span>
              <span className="service-row__content"><strong>{title}</strong><small>{text}</small></span>
              <ArrowRight className="service-row__arrow" />
            </Link>
          ))}
        </div>
      </section>

      <section className="section section--moments">
        <div className="shell">
          <SectionHeading eyebrow="生活动态" title="从真实日常，慢慢认识一个人" actionLabel="查看全部动态" actionTo="/moments" />
          <div className="moment-cluster">
            {moments.map((moment, index) => (
              <article className={`moment-card moment-card--${index + 1}`} key={moment.id}>
                <img src={moment.image} alt={`${moment.author}分享的生活照片`} loading="lazy" />
                <div><strong>{moment.author}</strong><p>{moment.text}</p><span>{moment.time}</span></div>
              </article>
            ))}
          </div>
        </div>
      </section>

      <section className="section shell home-columns">
        <div>
          <SectionHeading eyebrow="近期活动" title="先在线上了解，也可以在线下见面" actionLabel="查看全部活动" actionTo="/activities" />
          <div className="activity-list">
            {activities.map((activity) => (
              <Link to="/activities" className="activity-row" key={activity.title}>
                <time>{activity.date}</time>
                <span><small>{activity.city}</small><strong>{activity.title}</strong><em>{activity.detail}</em></span>
                <b>{activity.status}</b>
              </Link>
            ))}
          </div>
        </div>
        <aside className="story-feature">
          <img src="/images/story-home.jpg" alt="一群朋友在户外轻松交流" loading="lazy" />
          <div>
            <span>幸福案例 · 演示内容</span>
            <h2>“我们没有急着证明合适，只是认真地多了解了一点。”</h2>
            <p>两位用户从共同的生活习惯聊起，在双方同意后开始真人联系。</p>
            <Link className="inline-link inline-link--light" to="/stories">阅读案例<ArrowRight size={18} /></Link>
          </div>
        </aside>
      </section>

      <section className="section safety-band">
        <div className="shell safety-band__inner">
          <div className="safety-band__lead">
            <ShieldCheck size={44} />
            <div><span>安心交往</span><h2>你的选择和隐私，始终由你决定</h2></div>
          </div>
          <div className="safety-list">
            <span>审核通过的照片才会公开展示</span>
            <span>联系方式默认不公开</span>
            <span>双方同意后才能真人聊天</span>
            <span>随时可以举报、拉黑或结束了解</span>
          </div>
          <Link className="button button--light" to="/safety">进入安全中心</Link>
        </div>
      </section>

      <section className="section shell">
        <SectionHeading eyebrow="婚恋课堂" title="认真交往，也需要一些实用准备" actionLabel="查看更多文章" actionTo="/classroom" />
        <div className="article-list">
          {classroomArticles.map((article) => (
            <Link to="/classroom" key={article.title}>
              <span>{article.category}</span>
              <strong>{article.title}</strong>
              <small>{article.readTime}</small>
              <Newspaper />
            </Link>
          ))}
        </div>
      </section>
    </>
  );
}
