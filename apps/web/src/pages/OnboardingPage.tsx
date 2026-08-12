import { ArrowLeft, ArrowRight, Check, ImagePlus, Save, ShieldCheck } from "lucide-react";
import { useEffect, useMemo, useState } from "react";
import { Link, useSearchParams } from "react-router-dom";

const steps = [
  { id: "account", label: "账号确认", short: "账号" },
  { id: "profile", label: "基本资料", short: "资料" },
  { id: "photos", label: "上传照片", short: "照片" },
  { id: "preferences", label: "交往期待", short: "期待" },
  { id: "questions", label: "关系问答", short: "问答" },
] as const;

const questionGroups = [
  { title: "相处与沟通", questions: ["出现分歧时，你通常怎样处理？", "什么样的相处会让你感到安心？"] },
  { title: "生活与未来", questions: ["你理想中的周末是什么样的？", "未来几年是否愿意为关系调整城市？"] },
  { title: "边界与表达", questions: ["哪些行为是你明确不能接受的？", "你最希望对方先了解你的哪一面？"] },
];

export function OnboardingPage() {
  const [searchParams] = useSearchParams();
  const [currentStep, setCurrentStep] = useState(0);
  const [saved, setSaved] = useState(false);
  const returnTo = searchParams.get("next");
  const intent = searchParams.get("intent");
  const safeReturnTo = returnTo?.startsWith("/") && !returnTo.startsWith("//") ? returnTo : "/find";
  const completionTarget = useMemo(() => {
    if (intent !== "favorite") return safeReturnTo;
    const [pathAndQuery, hash] = safeReturnTo.split("#", 2);
    const separator = pathAndQuery.includes("?") ? "&" : "?";
    return `${pathAndQuery}${separator}favorited=1${hash ? `#${hash}` : ""}`;
  }, [intent, safeReturnTo]);
  const progress = Math.round(((currentStep + 1) / steps.length) * 100);

  useEffect(() => {
    const raw = localStorage.getItem("ai-marriage-onboarding-step");
    if (raw) setCurrentStep(Math.min(Number(raw) || 0, steps.length - 1));
  }, []);

  const contextText = useMemo(() => {
    if (intent === "favorite") return "完成后会回到刚才的用户资料，并保留你的“感兴趣”选择。";
    if (returnTo?.includes("matchmaking")) return "完成后会直接带你回到刚才选择的 AI 分身聊天。";
    return "可以随时保存并稍后继续，已经填写的内容不会丢失。";
  }, [intent, returnTo]);

  function saveDraft() {
    localStorage.setItem("ai-marriage-onboarding-step", String(currentStep));
    setSaved(true);
    window.setTimeout(() => setSaved(false), 1800);
  }

  function nextStep() {
    const next = Math.min(currentStep + 1, steps.length - 1);
    setCurrentStep(next);
    localStorage.setItem("ai-marriage-onboarding-step", String(next));
  }

  return (
    <div className="onboarding-page">
      <div className="shell onboarding-shell">
        <header className="onboarding-header">
          <Link className="back-link" to={returnTo ? safeReturnTo : "/"}><ArrowLeft />暂时返回</Link>
          <div><span>统一入口</span><h1>建立婚恋档案</h1><p>{contextText}</p></div>
          <button className="button button--soft" type="button" onClick={saveDraft}><Save />{saved ? "已保存" : "保存并稍后继续"}</button>
        </header>

        <div className="onboarding-progress" aria-label={`建档完成 ${progress}%`}>
          <div className="onboarding-progress__top"><strong>第 {currentStep + 1} 步，共 {steps.length} 步</strong><span>已完成 {progress}%</span></div>
          <div className="progress-track"><span style={{ width: `${progress}%` }} /></div>
          <ol>
            {steps.map((step, index) => (
              <li key={step.id} className={index === currentStep ? "is-current" : index < currentStep ? "is-complete" : ""}>
                <button type="button" onClick={() => setCurrentStep(index)} aria-current={index === currentStep ? "step" : undefined}>
                  <b>{index < currentStep ? <Check size={17} /> : index + 1}</b><span>{step.label}</span><small>{step.short}</small>
                </button>
              </li>
            ))}
          </ol>
        </div>

        <section className="onboarding-card">
          {currentStep === 0 ? <AccountStep /> : null}
          {currentStep === 1 ? <ProfileStep /> : null}
          {currentStep === 2 ? <PhotosStep /> : null}
          {currentStep === 3 ? <PreferencesStep /> : null}
          {currentStep === 4 ? <QuestionsStep /> : null}
          <div className="onboarding-card__footer">
            <button className="button button--text" type="button" disabled={currentStep === 0} onClick={() => setCurrentStep((step) => Math.max(0, step - 1))}><ArrowLeft />上一步</button>
            {currentStep < steps.length - 1 ? (
              <button className="button button--primary" type="button" onClick={nextStep}>保存并继续<ArrowRight /></button>
            ) : (
              <Link className="button button--primary" to={completionTarget}>完成建档，开始寻找<Check /></Link>
            )}
          </div>
        </section>

        <p className="privacy-note"><ShieldCheck />标注为“仅用于智能牵线”的内容不会直接展示给其他用户。</p>
      </div>
    </div>
  );
}

function StepIntro({ title, description, time }: { title: string; description: string; time: string }) {
  return <div className="step-intro"><span>预计用时 {time}</span><h2>{title}</h2><p>{description}</p></div>;
}

function AccountStep() {
  return <><StepIntro title="先确认你的账号" description="我们只使用手机号完成登录和重要通知，不会把手机号展示给其他用户。" time="1 分钟" /><div className="form-grid"><label><span>手机号码</span><input type="tel" placeholder="请输入常用手机号" /></label><label><span>验证码</span><span className="input-with-action"><input inputMode="numeric" placeholder="6 位验证码" /><button type="button">获取验证码</button></span></label></div><label className="check-row"><input type="checkbox" defaultChecked />我已阅读并同意《用户协议》和《隐私政策》</label></>;
}

function ProfileStep() {
  return <><StepIntro title="介绍一下自己" description="这里填写的是基本公开资料。详细地址、手机号和真实姓名不会公开。" time="3 分钟" /><div className="form-grid"><label><span>昵称</span><input placeholder="其他用户看到的称呼" /></label><label><span>性别</span><select defaultValue="女性"><option>女性</option><option>男性</option></select></label><label><span>出生年月</span><input type="month" /></label><label><span>所在城市</span><select defaultValue="上海"><option>上海</option><option>杭州</option><option>南京</option><option>苏州</option></select></label><label><span>婚姻状态</span><select><option>未婚</option><option>离异</option><option>丧偶</option></select></label><label><span>职业大类</span><input placeholder="例如：教育、制造、医护" /></label><label className="form-grid__wide"><span>简单介绍自己</span><textarea placeholder="可以写写你的性格、生活习惯和兴趣。" /></label></div></>;
}

function PhotosStep() {
  return <><StepIntro title="上传真实、清晰的照片" description="主照片审核通过后才会出现在匹配大厅。建议上传正面、自然光、近期生活照片。" time="2 分钟" /><div className="photo-upload"><ImagePlus size={42} /><strong>点击选择照片</strong><p>支持 JPG、PNG、WebP，单张不超过 8MB</p><button className="button button--soft" type="button">选择照片</button></div><div className="form-tip"><ShieldCheck /><span><strong>照片如何展示？</strong>你可以选择主照片，也可以把其他照片设置为仅登录用户可见。</span></div></>;
}

function PreferencesStep() {
  return <><StepIntro title="你希望认识怎样的人" description="这些条件会帮助系统缩小范围。你之后可以在个人中心随时修改。" time="3 分钟" /><div className="form-grid"><label><span>想认识</span><select><option>男性</option><option>女性</option></select></label><label><span>交往目标</span><select><option>认真交往</option><option>以结婚为目标</option><option>先认识了解</option></select></label><fieldset><legend>希望年龄</legend><select><option>40</option><option>45</option><option>50</option></select><span>至</span><select><option>50</option><option>55</option><option>60</option></select></fieldset><label><span>希望地区</span><select><option>同城优先</option><option>同省也可以</option><option>不限地区</option></select></label><label className="form-grid__wide"><span>最看重的品质</span><input placeholder="例如：真诚、有责任心、情绪稳定" /></label><label className="form-grid__wide"><span>明确不能接受的事项</span><textarea placeholder="这些内容仅用于智能牵线，不会直接公开。" /></label></div></>;
}

function QuestionsStep() {
  return <><StepIntro title="关系与生活问答" description="一共 15 个问题，首版先展示其中 6 个。原始回答不会公开，可以分组完成。" time="约 8 分钟" /><div className="question-groups">{questionGroups.map((group, groupIndex) => <fieldset key={group.title}><legend>{groupIndex + 1}. {group.title}</legend>{group.questions.map((question, index) => <label key={question}><span>{question}</span><textarea placeholder={index === 0 ? "写下你的真实想法即可，不需要标准答案。" : "可以稍后回来继续填写。"} /></label>)}</fieldset>)}</div></>;
}
