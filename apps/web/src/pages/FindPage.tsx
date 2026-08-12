import type { Gender, MaritalStatus, RelationshipGoal } from "@ai-marriage/shared";
import { Filter, RotateCcw, Search, SlidersHorizontal } from "lucide-react";
import { useMemo, useState } from "react";
import { useSearchParams } from "react-router-dom";
import { MemberCard } from "../components/MemberCard";
import { cities, members } from "../data/members";

const maritalStatuses: Array<"不限" | MaritalStatus> = ["不限", "未婚", "离异", "丧偶"];
const goals: Array<"不限" | RelationshipGoal> = ["不限", "认真交往", "以结婚为目标", "先认识了解"];

export function FindPage() {
  const [searchParams, setSearchParams] = useSearchParams();
  const [mobileFiltersOpen, setMobileFiltersOpen] = useState(false);
  const [draft, setDraft] = useState(() => ({
    gender: searchParams.get("gender") ?? "不限",
    minAge: searchParams.get("minAge") ?? "35",
    maxAge: searchParams.get("maxAge") ?? "65",
    city: searchParams.get("city") ?? "不限",
    maritalStatus: searchParams.get("maritalStatus") ?? "不限",
    goal: searchParams.get("goal") ?? "不限",
  }));

  const applied = {
    gender: searchParams.get("gender") ?? "不限",
    minAge: Number(searchParams.get("minAge") ?? 35),
    maxAge: Number(searchParams.get("maxAge") ?? 65),
    city: searchParams.get("city") ?? "不限",
    maritalStatus: searchParams.get("maritalStatus") ?? "不限",
    goal: searchParams.get("goal") ?? "不限",
  };

  const activeFilterCount = [applied.gender, applied.city, applied.maritalStatus, applied.goal]
    .filter((value) => value !== "不限").length + (applied.minAge !== 35 || applied.maxAge !== 65 ? 1 : 0);

  const filteredMembers = useMemo(() => members.filter((member) => {
    if (applied.gender !== "不限" && member.gender !== applied.gender) return false;
    if (member.age < applied.minAge || member.age > applied.maxAge) return false;
    if (applied.city !== "不限" && member.city !== applied.city) return false;
    if (applied.maritalStatus !== "不限" && member.maritalStatus !== applied.maritalStatus) return false;
    return applied.goal === "不限" || member.goal === applied.goal;
  }), [applied.city, applied.gender, applied.goal, applied.maritalStatus, applied.maxAge, applied.minAge]);

  function updateDraft(key: keyof typeof draft, value: string) {
    setDraft((current) => ({ ...current, [key]: value }));
  }

  function applyFilters() {
    const params = new URLSearchParams();
    Object.entries(draft).forEach(([key, value]) => {
      if (value !== "不限" && !((key === "minAge" && value === "35") || (key === "maxAge" && value === "65"))) {
        params.set(key, value);
      }
    });
    setSearchParams(params);
    setMobileFiltersOpen(false);
  }

  function resetFilters() {
    const defaults = { gender: "不限", minAge: "35", maxAge: "65", city: "不限", maritalStatus: "不限", goal: "不限" };
    setDraft(defaults);
    setSearchParams({});
  }

  return (
    <div className="page-shell shell">
      <header className="page-header page-header--split">
        <div><span>寻找缘分</span><h1>寻找适合你的缘分</h1><p>按你在意的条件筛选，也可以先看看更多真实生活信息。</p></div>
        <button className="button button--soft mobile-filter-button" type="button" onClick={() => setMobileFiltersOpen(true)}>
          <SlidersHorizontal /> 筛选条件{activeFilterCount ? `（${activeFilterCount}）` : ""}
        </button>
      </header>

      <div className="find-layout">
        <aside className={`filter-panel ${mobileFiltersOpen ? "is-open" : ""}`} aria-label="筛选条件">
          <div className="filter-panel__head"><strong><Filter />筛选条件</strong><span>已选 {activeFilterCount} 项</span></div>
          <label><span>想认识</span><select value={draft.gender} onChange={(event) => updateDraft("gender", event.target.value)}><option>不限</option><option>女性</option><option>男性</option></select></label>
          <fieldset><legend>年龄范围</legend><select aria-label="最小年龄" value={draft.minAge} onChange={(event) => updateDraft("minAge", event.target.value)}>{[35, 40, 45, 50, 55].map((age) => <option key={age}>{age}</option>)}</select><span>至</span><select aria-label="最大年龄" value={draft.maxAge} onChange={(event) => updateDraft("maxAge", event.target.value)}>{[45, 50, 55, 60, 65].map((age) => <option key={age}>{age}</option>)}</select></fieldset>
          <label><span>所在城市</span><select value={draft.city} aria-label="所在城市" onChange={(event) => updateDraft("city", event.target.value)}>{cities.map((city) => <option key={city}>{city}</option>)}</select></label>
          <label><span>婚姻状态</span><select value={draft.maritalStatus} onChange={(event) => updateDraft("maritalStatus", event.target.value)}>{maritalStatuses.map((status) => <option key={status}>{status}</option>)}</select></label>
          <label><span>交往目标</span><select value={draft.goal} onChange={(event) => updateDraft("goal", event.target.value)}>{goals.map((goal) => <option key={goal}>{goal}</option>)}</select></label>
          <div className="filter-panel__actions">
            <button className="button button--primary" type="button" onClick={applyFilters}><Search />应用筛选</button>
            <button className="button button--text" type="button" onClick={resetFilters}><RotateCcw />重置</button>
            <button className="button button--soft filter-panel__cancel" type="button" onClick={() => setMobileFiltersOpen(false)}>取消</button>
          </div>
        </aside>

        <section className="find-results" aria-live="polite">
          <div className="result-toolbar">
            <div><strong>找到 {filteredMembers.length} 位演示会员</strong><span>{applied.city === "不限" ? "全部城市" : applied.city} · 仅显示有照片资料</span></div>
            <label><span>排序</span><select defaultValue="推荐优先"><option>推荐优先</option><option>最近活跃</option><option>最新加入</option></select></label>
          </div>
          {filteredMembers.length ? (
            <div className="member-grid member-grid--results">
              {filteredMembers.map((member) => <MemberCard member={member} key={member.id} />)}
            </div>
          ) : (
            <div className="empty-state">
              <Search size={38} />
              <h2>暂时没有符合全部条件的人</h2>
              <p>可以放宽城市或年龄范围，再看看其他愿意认真认识的人。</p>
              <button className="button button--primary" type="button" onClick={resetFilters}>清除筛选条件</button>
            </div>
          )}
        </section>
      </div>
    </div>
  );
}
