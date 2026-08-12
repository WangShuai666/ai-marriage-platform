import "@testing-library/jest-dom/vitest";
import { render, screen } from "@testing-library/react";
import userEvent from "@testing-library/user-event";
import { MemoryRouter } from "react-router-dom";
import { describe, expect, it } from "vitest";
import { FindPage } from "./FindPage";

describe("匹配大厅", () => {
  it("可以按城市筛选且明确显示已选条件数", async () => {
    const user = userEvent.setup();
    render(<MemoryRouter><FindPage /></MemoryRouter>);
    expect(screen.getByRole("heading", { name: "寻找适合你的缘分" })).toBeVisible();
    await user.selectOptions(screen.getByLabelText("所在城市"), "上海");
    await user.click(screen.getByRole("button", { name: /应用筛选/ }));
    expect(screen.getByText(/已选 1 项/)).toBeVisible();
    expect(screen.getByText(/找到 3 位演示会员/)).toBeVisible();
  });
});
