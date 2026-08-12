import { Bot, Check, ChevronLeft, Flag, MessageCircleMore, MoreVertical, Send, ShieldCheck, UserRound } from "lucide-react";
import { useState } from "react";
import { Link, useParams } from "react-router-dom";
import { getMember } from "../data/members";

const suggestions = ["TA 平时喜欢怎样安排周末？", "TA 希望建立怎样的关系？", "TA 在沟通中最看重什么？", "TA 对未来生活有什么期待？"];

type ChatMessage = { side: "user" | "avatar"; text: string };

function createReply(question: string, name: string) {
  if (question.includes("周末")) return `${name}的档案里提到，周末更喜欢散步、看书或做一顿家常饭，也愿意偶尔安排短途旅行。`;
  if (question.includes("关系")) return `${name}希望从认真、坦诚的了解开始。双方都觉得舒服时，再逐步讨论更长期的计划。`;
  if (question.includes("沟通")) return `${name}比较看重有事直说、彼此尊重。遇到分歧时，希望先把情绪放平，再一起商量。`;
  return `${name}对未来的期待偏稳定，也希望双方保留各自的生活空间。这个问题仍建议在真人聊天开启后，由本人进一步确认。`;
}

export function AvatarChatPage() {
  const { memberId } = useParams();
  const member = getMember(memberId) ?? getMember("lin-wanqing")!;
  const [draft, setDraft] = useState("");
  const [askedQuestions, setAskedQuestions] = useState<string[]>([]);
  const [requestSent, setRequestSent] = useState(false);
  const [messages, setMessages] = useState<ChatMessage[]>([
    { side: "avatar", text: `你好，我是${member.nickname}的 AI 分身。我可以根据 TA 授权的婚恋档案，回答一些生活习惯、沟通方式和关系期待方面的问题。` },
  ]);

  function send(text = draft) {
    const question = text.trim();
    if (!question) return;
    setMessages((current) => [...current, { side: "user", text: question }, { side: "avatar", text: createReply(question, member.nickname) }]);
    setAskedQuestions((current) => current.includes(question) ? current : [...current, question]);
    setDraft("");
  }

  const canRequestChat = askedQuestions.length >= 3;

  return (
    <div className="chat-page shell">
      <header className="chat-header">
        <Link className="icon-button" to="/matchmaking" aria-label="返回智能牵线"><ChevronLeft /></Link>
        <img src={member.photoUrl} alt={`${member.nickname}的演示头像`} />
        <div><strong>{member.nickname}的 AI 分身</strong><span><Bot size={15} />不是本人实时回复</span></div>
        <button className="icon-button" type="button" aria-label="更多操作" title="更多操作"><MoreVertical /></button>
      </header>
      <div className="chat-disclosure"><ShieldCheck />这是根据 TA 授权的婚恋档案生成的 AI 分身，不会提供联系方式，也不能替本人承诺。</div>
      <div className="chat-layout">
        <aside className="chat-profile">
          <img src={member.photoUrl} alt="" />
          <h2>{member.nickname}，{member.age} 岁</h2>
          <p>{member.city} · {member.job}</p>
          <div className="tag-list">{member.tags.map((tag) => <span key={tag}>{tag}</span>)}</div>
          <Link className="inline-link" to={`/member/${member.id}`}>查看本人资料</Link>
        </aside>
        <section className="chat-window" aria-label={`与${member.nickname}的AI分身聊天`}>
          <div className="chat-messages" aria-live="polite">
            {messages.map((message, index) => (
              <div key={`${message.side}-${index}`} className={`chat-bubble chat-bubble--${message.side}`}>
                <span>{message.side === "avatar" ? <Bot /> : <UserRound />}</span><p>{message.text}</p>
              </div>
            ))}
          </div>
          <section className={`chat-readiness${canRequestChat ? " is-ready" : ""}`} aria-label="进一步了解建议">
            <div className="chat-readiness__heading">
              <span>{canRequestChat ? <Check /> : <MessageCircleMore />}</span>
              <div>
                <strong>{canRequestChat ? "基础了解已完成" : `再了解 ${3 - askedQuestions.length} 个主题`}</strong>
                <p>{canRequestChat ? "你们已经聊过生活、关系和沟通等主题，可以申请与本人进一步聊天。" : "建议先从生活习惯、关系期待和沟通方式开始了解。"}</p>
              </div>
            </div>
            {canRequestChat ? (
              <div className="chat-advice">
                <div><span>值得继续了解</span><p>你们都重视真诚沟通，也愿意循序渐进地建立关系。</p></div>
                <div><span>建议当面确认</span><p>未来生活安排和彼此空间，可以在真人聊天中进一步交流。</p></div>
              </div>
            ) : null}
            {requestSent ? (
              <p className="chat-request-sent" role="status"><Check />申请已发送，等待对方回应</p>
            ) : (
              <button className="button button--primary" type="button" disabled={!canRequestChat} onClick={() => setRequestSent(true)}>
                申请与本人聊天<MessageCircleMore />
              </button>
            )}
          </section>
          <div className="chat-suggestions" aria-label="快捷问题">
            {suggestions.map((suggestion) => <button type="button" key={suggestion} onClick={() => setDraft(suggestion)}>{suggestion}</button>)}
          </div>
          <form className="chat-composer" onSubmit={(event) => { event.preventDefault(); send(); }}>
            <label htmlFor="chat-input">输入想了解的问题</label>
            <textarea id="chat-input" value={draft} onChange={(event) => setDraft(event.target.value)} placeholder="例如：TA 平时喜欢怎样安排周末？" />
            <div><button className="button button--text" type="button"><Flag />举报回答</button><button className="button button--primary" type="submit">发送<Send /></button></div>
          </form>
        </section>
      </div>
    </div>
  );
}
