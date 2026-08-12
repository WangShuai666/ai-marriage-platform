import { Bell, Check, MessageCircleMore, ShieldCheck, UserCheck } from "lucide-react";
import { useState } from "react";
import { members } from "../data/members";

type MessageTab = "requests" | "chats" | "notices";

export function MessagesPage() {
  const [approved, setApproved] = useState(false);
  const [activeTab, setActiveTab] = useState<MessageTab>("requests");

  return (
    <div className="page-shell shell">
      <header className="page-header"><span>消息</span><h1>联系申请与真人消息</h1><p>只有双方都同意后，真人聊天才会开放。</p></header>
      <div className="message-tabs" aria-label="消息分类">
        <button className={activeTab === "requests" ? "is-active" : ""} type="button" aria-pressed={activeTab === "requests"} onClick={() => setActiveTab("requests")}><UserCheck />聊天申请 <b>1</b></button>
        <button className={activeTab === "chats" ? "is-active" : ""} type="button" aria-pressed={activeTab === "chats"} onClick={() => setActiveTab("chats")}><MessageCircleMore />真人聊天</button>
        <button className={activeTab === "notices" ? "is-active" : ""} type="button" aria-pressed={activeTab === "notices"} onClick={() => setActiveTab("notices")}><Bell />系统通知</button>
      </div>
      <div className="message-panel" aria-live="polite">
        {activeTab === "requests" ? (
          <section className="request-card">
            <img src={members[1].photoUrl} alt={`${members[1].nickname}的演示头像`} />
            <div><span>收到新的聊天申请</span><h2>{members[1].nickname}，{members[1].age} 岁</h2><p>“你好，我看过我们的了解建议，愿意和你本人再聊聊。”</p><small>今天 14:26</small></div>
            {approved ? <span className="approved-state"><Check />已同意，可以聊天</span> : <div className="request-card__actions"><button className="button button--primary" type="button" onClick={() => setApproved(true)}>同意聊天</button><button className="button button--soft" type="button">暂不接受</button></div>}
          </section>
        ) : null}
        {activeTab === "chats" && !approved ? (
          <section className="message-empty"><MessageCircleMore /><h2>还没有开启的真人聊天</h2><p>同意聊天申请后，对话会出现在这里。</p><button className="button button--soft" type="button" onClick={() => setActiveTab("requests")}>查看聊天申请</button></section>
        ) : null}
        {activeTab === "chats" && approved ? (
          <section className="request-card request-card--conversation">
            <img src={members[1].photoUrl} alt={`${members[1].nickname}的演示头像`} />
            <div><span>真人聊天已开启</span><h2>{members[1].nickname}</h2><p>你们已经可以直接聊天，先从刚才共同关注的话题开始吧。</p><small>刚刚</small></div>
            <button className="button button--primary" type="button">进入聊天</button>
          </section>
        ) : null}
        {activeTab === "notices" ? (
          <section className="system-notice"><span><ShieldCheck /></span><div><h2>资料审核已完成</h2><p>你的头像和基础资料已经通过审核，现在可以正常展示在匹配大厅。</p><small>昨天 18:40</small></div></section>
        ) : null}
      </div>
      <div className="ai-explainer"><ShieldCheck /><div><strong>安全提示</strong><p>不要急于交换联系方式或转账。首次线下见面请选择公共场所，并告诉家人或朋友。</p></div></div>
    </div>
  );
}
