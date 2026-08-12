import "@testing-library/jest-dom/vitest";
import { cleanup, render, screen } from "@testing-library/react";
import userEvent from "@testing-library/user-event";
import { MemoryRouter, Route, Routes } from "react-router-dom";
import { afterEach, describe, expect, it } from "vitest";
import { AvatarChatPage } from "./AvatarChatPage";

describe("AI 分身聊天", () => {
  afterEach(cleanup);

  it("完成三个了解主题后可以申请与本人聊天", async () => {
    const user = userEvent.setup();
    render(
      <MemoryRouter initialEntries={["/matchmaking/lin-wanqing/chat"]}>
        <Routes>
          <Route path="/matchmaking/:memberId/chat" element={<AvatarChatPage />} />
        </Routes>
      </MemoryRouter>,
    );

    expect(screen.getByRole("button", { name: "申请与本人聊天" })).toBeDisabled();

    for (const question of ["周末怎么安排？", "希望建立怎样的关系？", "沟通中最看重什么？"]) {
      await user.clear(screen.getByLabelText("输入想了解的问题"));
      await user.type(screen.getByLabelText("输入想了解的问题"), question);
      await user.click(screen.getByRole("button", { name: /发送/ }));
    }

    const requestButton = screen.getByRole("button", { name: "申请与本人聊天" });
    expect(requestButton).toBeEnabled();
    expect(screen.getByText(/可以申请与本人进一步聊天/)).toBeVisible();

    await user.click(requestButton);
    expect(screen.getByText("申请已发送，等待对方回应")).toBeVisible();
  });
});
