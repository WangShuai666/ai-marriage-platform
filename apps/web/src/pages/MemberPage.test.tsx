import "@testing-library/jest-dom/vitest";
import { cleanup, render, screen } from "@testing-library/react";
import { MemoryRouter, Route, Routes } from "react-router-dom";
import { afterEach, describe, expect, it } from "vitest";
import { MemberPage } from "./MemberPage";

describe("用户详情", () => {
  afterEach(cleanup);

  it("建档返回后说明已记录感兴趣", () => {
    render(
      <MemoryRouter initialEntries={["/member/lin-wanqing?favorited=1"]}>
        <Routes><Route path="/member/:memberId" element={<MemberPage />} /></Routes>
      </MemoryRouter>,
    );

    expect(screen.getByRole("status")).toHaveTextContent("已记录感兴趣");
  });
});
