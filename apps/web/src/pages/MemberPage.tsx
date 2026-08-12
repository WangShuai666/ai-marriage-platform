import { ArrowLeft, Bot, Check, Heart, MapPin, MessageCircleMore, ShieldAlert, ShieldCheck } from "lucide-react";
import { Link, useParams, useSearchParams } from "react-router-dom";
import { getMember } from "../data/members";

export function MemberPage() {
  const { memberId } = useParams();
  const [searchParams] = useSearchParams();
  const member = getMember(memberId);

  if (!member) {
    return <div className="page-shell shell"><div className="empty-state"><h1>没有找到这位用户</h1><Link className="button button--primary" to="/find">返回寻找缘分</Link></div></div>;
  }

  const next = encodeURIComponent(`/member/${member.id}`);

  return (
    <div className="page-shell shell member-detail">
      <Link className="back-link" to="/find"><ArrowLeft />返回寻找缘分</Link>
      {searchParams.get("favorited") === "1" ? <p className="favorite-confirmation" role="status"><Check />已记录感兴趣，接下来可以继续了解 TA</p> : null}
      <div className="member-detail__grid">
        <div className="member-gallery">
          <img src={member.photoUrl} alt={`${member.nickname}的演示头像`} />
          <span className="demo-badge">演示资料</span>
        </div>
        <section className="member-profile">
          <div className="member-profile__title">
            <div><span>{member.activeLabel}</span><h1>{member.nickname}，{member.age} 岁</h1></div>
            <ShieldCheck aria-label="资料已审核" />
          </div>
          <p className="member-profile__location"><MapPin />{member.city} · {member.district} · {member.job}</p>
          <dl>
            <div><dt>婚姻状态</dt><dd>{member.maritalStatus}</dd></div>
            <div><dt>交往目标</dt><dd>{member.goal}</dd></div>
          </dl>
          <div className="tag-list tag-list--large">{member.tags.map((tag) => <span key={tag}>{tag}</span>)}</div>
          <div className="profile-section"><h2>关于我</h2><p>{member.introduction}</p></div>
          <div className="profile-section profile-section--notice"><ShieldAlert /><p>平台不会公开手机号、微信或详细地址。线下见面请选择公共场所。</p></div>
          <div className="member-profile__actions">
            <Link className="button button--soft" to={`/onboarding?next=${next}&intent=favorite`}><Heart />感兴趣</Link>
            <Link className="button button--primary" to={`/onboarding?next=${encodeURIComponent(`/matchmaking/${member.id}/chat`)}&member=${member.id}`}><Bot />和 TA 的 AI 分身聊聊</Link>
          </div>
          <p className="ai-disclosure"><MessageCircleMore />AI 分身根据本人授权的婚恋档案回答，不是本人实时回复。</p>
        </section>
      </div>
    </div>
  );
}
