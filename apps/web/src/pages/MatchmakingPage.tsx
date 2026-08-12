import { ArrowRight, Bot, Clock3, Heart, MessageCircleMore, ShieldCheck } from "lucide-react";
import { Link } from "react-router-dom";
import { members } from "../data/members";

const states = [
  { member: members[0], label: "可以先和 TA 的 AI 分身聊聊", action: "开始了解", tone: "ready" },
  { member: members[2], label: "正在了解", action: "继续聊天", tone: "learning" },
  { member: members[4], label: "可以申请与本人聊天", action: "查看建议", tone: "contact" },
];

export function MatchmakingPage() {
  return (
    <div className="page-shell shell">
      <header className="page-header"><span>智能牵线</span><h1>先安心了解，再决定是否联系</h1><p>这里集中显示你感兴趣的人和当前了解进度。AI 只帮助整理信息，最终选择始终由你决定。</p></header>
      <div className="matchmaking-summary">
        <div><Heart /><span><strong>3</strong>我感兴趣的人</span></div>
        <div><MessageCircleMore /><span><strong>1</strong>正在了解</span></div>
        <div><ShieldCheck /><span><strong>1</strong>可以申请真人聊天</span></div>
      </div>
      <section className="connection-list" aria-label="智能牵线对象">
        {states.map(({ member, label, action, tone }) => (
          <article key={member.id}>
            <img src={member.photoUrl} alt={`${member.nickname}的演示头像`} />
            <div className="connection-list__profile"><span>{member.city} · {member.job}</span><h2>{member.nickname}，{member.age} 岁</h2><p>{member.goal}</p></div>
            <div className={`connection-status connection-status--${tone}`}><Clock3 /><span>{label}</span></div>
            <Link className="button button--primary" to={`/matchmaking/${member.id}/chat`}>{action}<ArrowRight /></Link>
          </article>
        ))}
      </section>
      <div className="ai-explainer"><Bot /><div><strong>AI 分身是什么？</strong><p>它根据本人授权的婚恋档案回答生活、沟通和关系期待等问题，不是本人实时回复，也不会公开联系方式或替本人作出承诺。</p></div></div>
    </div>
  );
}
