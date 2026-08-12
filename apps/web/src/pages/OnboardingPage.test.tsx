import "@testing-library/jest-dom/vitest";
import { cleanup, render, screen } from "@testing-library/react";
import userEvent from "@testing-library/user-event";
import { MemoryRouter } from "react-router-dom";
import { afterEach, beforeEach, describe, expect, it } from "vitest";
import { OnboardingPage } from "./OnboardingPage";

describe("统一婚恋建档入口", () => {
  beforeEach(() => localStorage.clear());
  afterEach(cleanup);

  it("在一个入口内列出账号、资料、照片、期待和问答", () => {
    render(<MemoryRouter><OnboardingPage /></MemoryRouter>);
    expect(screen.getByRole("heading", { name: "建立婚恋档案" })).toBeVisible();
    expect(screen.getByText("基本资料")).toBeVisible();
    expect(screen.getByText("上传照片")).toBeVisible();
    expect(screen.getByText("交往期待")).toBeVisible();
    expect(screen.getByText("关系问答")).toBeVisible();
    expect(screen.getByRole("button", { name: /保存并稍后继续/ })).toBeVisible();
  });

  it("从心仪对象进入时说明会保留原选择", () => {
    render(<MemoryRouter initialEntries={["/onboarding?intent=favorite&next=%2Fmember%2Flin-wanqing"]}><OnboardingPage /></MemoryRouter>);
    expect(screen.getByText(/保留你的“感兴趣”选择/)).toBeVisible();
  });

  it("完成建档后回到原对象并保留感兴趣状态", async () => {
    const user = userEvent.setup();
    render(<MemoryRouter initialEntries={["/onboarding?intent=favorite&next=%2Fmember%2Flin-wanqing"]}><OnboardingPage /></MemoryRouter>);
    await user.click(screen.getByRole("button", { name: /关系问答/ }));
    expect(screen.getByRole("link", { name: /完成建档/ })).toHaveAttribute("href", "/member/lin-wanqing?favorited=1");
  });
});
