import { ChevronDown, MapPin, Menu, ShieldCheck, X } from "lucide-react";
import { useState } from "react";
import { NavLink } from "react-router-dom";
import { mainNavigation } from "../app/navigation";
import { Brand } from "./Brand";

export function SiteHeader() {
  const [open, setOpen] = useState(false);

  return (
    <header className="site-header">
      <div className="utility-bar">
        <div className="shell utility-bar__inner">
          <span><ShieldCheck size={16} /> 资料审核与隐私保护</span>
          <button type="button" className="city-button" aria-label="切换城市">
            <MapPin size={16} /> 上海 <ChevronDown size={15} />
          </button>
        </div>
      </div>
      <div className="shell masthead">
        <Brand />
        <div className="masthead__actions">
          <NavLink className="text-action" to="/auth">登录</NavLink>
          <NavLink className="button button--primary button--small" to="/onboarding">免费加入</NavLink>
          <button
            className="menu-button"
            type="button"
            aria-expanded={open}
            aria-controls="main-navigation"
            aria-label={open ? "关闭主菜单" : "打开主菜单"}
            onClick={() => setOpen((value) => !value)}
          >
            {open ? <X /> : <Menu />}
          </button>
        </div>
      </div>
      <nav id="main-navigation" className={`main-nav ${open ? "is-open" : ""}`} aria-label="主导航">
        <div className="shell main-nav__inner">
          {mainNavigation.map((item) => (
            <NavLink
              key={item.to}
              to={item.to}
              end={item.to === "/"}
              onClick={() => setOpen(false)}
              className={({ isActive }) => isActive ? "is-active" : undefined}
            >
              {item.label}
            </NavLink>
          ))}
        </div>
      </nav>
    </header>
  );
}
