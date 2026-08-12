import "@testing-library/jest-dom/vitest";
import { cleanup, render, screen } from "@testing-library/react";
import userEvent from "@testing-library/user-event";
import { afterEach, describe, expect, it } from "vitest";
import { MessagesPage } from "./MessagesPage";

describe("消息中心", () => {
  afterEach(cleanup);

  it("可以在申请、真人聊天和系统通知之间切换", async () => {
    const user = userEvent.setup();
    render(<MessagesPage />);

    expect(screen.getByText("收到新的聊天申请")).toBeVisible();
    await user.click(screen.getByRole("button", { name: "真人聊天" }));
    expect(screen.getByText(/还没有开启的真人聊天/)).toBeVisible();
    await user.click(screen.getByRole("button", { name: "系统通知" }));
    expect(screen.getByText(/资料审核已完成/)).toBeVisible();
  });
});
