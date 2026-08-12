import cors from "@fastify/cors";
import Fastify from "fastify";

export function buildServer() {
  const app = Fastify({ logger: false });

  app.register(cors, { origin: true });

  app.get("/api/health", async () => ({ status: "ok", service: "ai-marriage-api" }));

  app.get("/api/members", async () => ({
    items: [
      { id: "lin-wanqing", nickname: "林婉清", age: 45, city: "上海", job: "教育工作者", verified: true },
      { id: "zhou-mingyuan", nickname: "周明远", age: 49, city: "上海", job: "工程项目管理", verified: true },
    ],
    notice: "仅返回允许公开的演示资料，不包含原始问答、匹配权重或模型提示词。",
  }));

  return app;
}
