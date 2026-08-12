import { ArrowRight, CalendarDays, Camera, Heart, MapPin, Newspaper, ShieldCheck } from "lucide-react";
import { Link } from "react-router-dom";
import { members } from "../data/members";
import { activities, classroomArticles, moments } from "../data/portalContent";

export function MomentsPage() {
  return <div className="page-shell shell"><header className="page-header"><span>生活动态</span><h1>从真实日常，了解真实的人</h1><p>看看大家最近的生活，也可以分享一段自己的日常。</p></header><div className="content-toolbar"><div className="segmented"><button className="is-active">同城</button><button>我关注的</button><button>最新</button></div><button className="button button--primary"><Camera />发布动态</button></div><div className="moments-feed">{[...moments, ...moments].map((moment, index) => <article key={`${moment.id}-${index}`}><header><img src={members[index % members.length].photoUrl} alt="" /><span><strong>{moment.author}</strong><small>{moment.time}</small></span></header><p>{moment.text}</p><img src={moment.image} alt={`${moment.author}分享的生活照片`} /><button type="button"><Heart />喜欢</button></article>)}</div></div>;
}

export function ActivitiesPage() {
  return <div className="page-shell shell"><header className="page-header"><span>线下活动</span><h1>在公开、轻松的场合认识新朋友</h1><p>活动人数适中，地点与注意事项会在报名页面清楚说明。</p></header><div className="activity-grid">{activities.map((activity, index) => <article key={activity.title}><div className={`activity-poster activity-poster--${index + 1}`}><CalendarDays /><span>{activity.date}</span></div><div><span><MapPin />{activity.city}</span><h2>{activity.title}</h2><p>{activity.detail}</p><b>{activity.status}</b><button className="button button--primary">查看并报名</button></div></article>)}</div></div>;
}

export function StoriesPage() {
  return <div className="page-shell shell"><header className="page-header"><span>幸福案例</span><h1>认真了解之后，关系才真正开始</h1><p>以下为产品演示案例，正式发布内容会使用化名并取得照片授权。</p></header><div className="story-list">{["从一顿家常饭聊起", "没有急着证明合适", "在同城活动里再次见面"].map((title, index) => <article key={title}><img src={["/images/story-1.jpg", "/images/story-home.jpg", "/images/story-2.jpg"][index]} alt="幸福案例演示图片" /><div><span>演示案例 {index + 1}</span><h2>{title}</h2><p>他们先从生活节奏和关系期待开始了解，在双方都愿意继续时，才开启真人交流。</p><Link className="inline-link" to="/stories">阅读完整案例<ArrowRight /></Link></div></article>)}</div></div>;
}

export function ClassroomPage() {
  return <div className="page-shell shell"><header className="page-header"><span>婚恋课堂</span><h1>把重要的话，提前想清楚</h1><p>关于安全、沟通、家庭和第一次见面的实用内容。</p></header><div className="classroom-layout"><aside><strong>文章分类</strong><button className="is-active">全部文章</button><button>安全防骗</button><button>相处沟通</button><button>家庭关系</button><button>线下见面</button></aside><section className="classroom-list">{classroomArticles.map((article, index) => <Link to="/classroom" key={article.title}><span className={`article-number article-number--${index + 1}`}>{String(index + 1).padStart(2, "0")}</span><div><small>{article.category}</small><h2>{article.title}</h2><p>用清楚、容易执行的方法，帮助你在认识和交往过程中保护自己，也尊重对方。</p><b>{article.readTime}</b></div><Newspaper /></Link>)}</section></div></div>;
}

export function MePage() {
  return <div className="page-shell shell"><header className="page-header"><span>我的</span><h1>管理你的婚恋档案</h1><p>资料、照片、择偶期待和 AI 分身都从这里统一管理。</p></header><div className="profile-dashboard"><section><span>档案完成度</span><strong>40%</strong><div className="progress-track"><span style={{ width: "40%" }} /></div><p>完成照片和关系问答后，就可以使用智能牵线。</p><Link className="button button--primary" to="/onboarding">继续完善档案</Link></section><div className="profile-menu">{["我的婚恋档案", "我的照片", "我的择偶要求", "我的 AI 分身", "我感兴趣的人", "安全与隐私"].map((item) => <button key={item}><span>{item}</span><ArrowRight /></button>)}</div></div></div>;
}

export function SafetyPage() {
  return <div className="page-shell shell"><header className="page-header"><span>安全中心</span><h1>认真交往，安全始终放在前面</h1><p>保护隐私、识别风险，也尊重自己和对方的边界。</p></header><div className="safety-topics">{["资料和照片经过审核", "联系方式默认不公开", "双方同意后才能聊天", "遇到骚扰可以举报拉黑"].map((item) => <article key={item}><ShieldCheck /><h2>{item}</h2><p>每一步都有清楚的状态和可撤回选择，不强迫用户继续联系。</p></article>)}</div><div className="warning-box"><strong>请特别注意</strong><p>不要向未见面的陌生人转账，不协助投资、代购或借款。发现诱导转账时请立即停止联系并举报。</p></div></div>;
}

export function AuthPage() {
  return <div className="auth-page"><section><span>欢迎回来</span><h1>登录缘来相伴</h1><p>登录后可以继续查看心仪对象、完成婚恋档案和处理聊天申请。</p><label><span>手机号码</span><input type="tel" placeholder="请输入手机号" /></label><label><span>验证码</span><span className="input-with-action"><input placeholder="6 位验证码" /><button type="button">获取验证码</button></span></label><button className="button button--primary button--block">登录</button><p className="auth-page__agreement">登录即表示你同意用户协议和隐私政策</p><Link className="inline-link" to="/onboarding">还没有账号？免费加入</Link></section></div>;
}
