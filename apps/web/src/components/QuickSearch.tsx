import type { FormEvent } from "react";
import { Search } from "lucide-react";
import { useNavigate } from "react-router-dom";

export function QuickSearch() {
  const navigate = useNavigate();

  function submit(event: FormEvent<HTMLFormElement>) {
    event.preventDefault();
    const formData = new FormData(event.currentTarget);
    const params = new URLSearchParams();
    for (const [key, value] of formData.entries()) {
      if (String(value) && String(value) !== "不限") params.set(key, String(value));
    }
    navigate(`/find?${params.toString()}`);
  }

  return (
    <form className="quick-search" onSubmit={submit} aria-label="快速寻找对象">
      <label>
        <span>我想认识</span>
        <select name="gender" defaultValue="女性">
          <option>女性</option>
          <option>男性</option>
        </select>
      </label>
      <fieldset>
        <legend>年龄范围</legend>
        <select name="minAge" defaultValue="40" aria-label="最小年龄">
          {[35, 40, 45, 50, 55].map((age) => <option key={age}>{age}</option>)}
        </select>
        <span>至</span>
        <select name="maxAge" defaultValue="55" aria-label="最大年龄">
          {[45, 50, 55, 60, 65].map((age) => <option key={age}>{age}</option>)}
        </select>
      </fieldset>
      <label>
        <span>所在城市</span>
        <select name="city" defaultValue="上海">
          <option>不限</option>
          <option>上海</option>
          <option>杭州</option>
          <option>南京</option>
          <option>苏州</option>
        </select>
      </label>
      <label>
        <span>婚姻状态</span>
        <select name="maritalStatus" defaultValue="不限">
          <option>不限</option>
          <option>未婚</option>
          <option>离异</option>
          <option>丧偶</option>
        </select>
      </label>
      <label>
        <span>交往目标</span>
        <select name="goal" defaultValue="认真交往">
          <option>不限</option>
          <option>认真交往</option>
          <option>以结婚为目标</option>
          <option>先认识了解</option>
        </select>
      </label>
      <button className="button button--primary quick-search__submit" type="submit">
        <Search size={20} /> 开始寻找
      </button>
    </form>
  );
}
