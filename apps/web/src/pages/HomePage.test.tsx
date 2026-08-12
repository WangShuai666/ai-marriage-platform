import "@testing-library/jest-dom/vitest";
import { render, screen } from "@testing-library/react";
import { MemoryRouter } from "react-router-dom";
import { describe, expect, it } from "vitest";
import { HomePage } from "./HomePage";

describe("婚恋门户首页", () => {
  it("首屏提供清晰的找对象入口和信任信息", () => {
    render(<MemoryRouter><HomePage /></MemoryRouter>);
    expect(screen.getByRole("heading", { name: "认真认识，安心交往" })).toBeVisible();
    expect(screen.getByRole("link", { name: /寻找合适对象/ })).toHaveAttribute("href", "/find");
    expect(screen.getByText("双方同意后聊天")).toBeVisible();
  });

  it("展示足够的人物照片卡片且明确标记演示资料", () => {
    render(<MemoryRouter><HomePage /></MemoryRouter>);
    expect(screen.getAllByRole("article", { name: /演示会员/ }).length).toBeGreaterThanOrEqual(8);
    expect(screen.getAllByText("演示资料").length).toBeGreaterThanOrEqual(8);
  });

  it("不在首页公开核心算法说明", () => {
    render(<MemoryRouter><HomePage /></MemoryRouter>);
    expect(screen.queryByText(/匹配权重|Prompt|分数阈值/)).not.toBeInTheDocument();
  });
});
