import type { Member } from "@ai-marriage/shared";
import { Heart, MapPin, ShieldCheck } from "lucide-react";
import { Link, useLocation } from "react-router-dom";

interface MemberCardProps {
  member: Member;
  recommendation?: string;
}

export function MemberCard({ member, recommendation }: MemberCardProps) {
  const location = useLocation();
  const next = encodeURIComponent(`/member/${member.id}`);
  const source = encodeURIComponent(`${location.pathname}${location.search}`);

  return (
    <article className="member-card" aria-label={`演示会员 ${member.nickname}`}>
      <Link className="member-card__media" to={`/member/${member.id}`} aria-label={`查看 ${member.nickname} 的资料`}>
        <img src={member.photoUrl} alt={`${member.nickname}的演示头像`} loading="lazy" />
        <span className="demo-badge">演示资料</span>
        <span className="active-badge">{member.activeLabel}</span>
      </Link>
      <div className="member-card__body">
        <div className="member-card__title">
          <h3>{member.nickname}，{member.age} 岁</h3>
          {member.verified ? <ShieldCheck size={19} aria-label="资料已审核" /> : null}
        </div>
        <p className="member-card__location"><MapPin size={16} />{member.city} · {member.job}</p>
        <p>{member.maritalStatus} · {member.goal}</p>
        <div className="tag-list">
          {member.tags.slice(0, 3).map((tag) => <span key={tag}>{tag}</span>)}
        </div>
        {recommendation ? <p className="member-card__reason">{recommendation}</p> : null}
        <div className="member-card__actions">
          <Link className="button button--soft button--block" to={`/member/${member.id}`}>查看资料</Link>
          <Link
            className="icon-button"
            to={`/onboarding?next=${next}&source=${source}&intent=favorite`}
            aria-label={`对 ${member.nickname} 感兴趣`}
            title="感兴趣"
          >
            <Heart />
          </Link>
        </div>
      </div>
    </article>
  );
}
