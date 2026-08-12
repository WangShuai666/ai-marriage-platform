import { afterEach, describe, expect, it } from "vitest";
import { buildServer } from "./server.js";

const app = buildServer();

afterEach(async () => {
  await app.ready();
});

describe("API", () => {
  it("提供健康检查", async () => {
    const response = await app.inject({ method: "GET", url: "/api/health" });
    expect(response.statusCode).toBe(200);
    expect(response.json()).toEqual({ status: "ok", service: "ai-marriage-api" });
  });

  it("公开成员接口不返回内部算法字段", async () => {
    const response = await app.inject({ method: "GET", url: "/api/members" });
    const body = response.json();
    expect(body.items.length).toBeGreaterThan(0);
    expect(JSON.stringify(body)).not.toMatch(/prompt|weight|answer/i);
  });
});
