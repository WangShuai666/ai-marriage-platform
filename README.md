# 缘来相伴 AI 婚恋平台

这是按照 `docs/ai-marriage-matching-demo-spec.md` 搭建的正式项目首版，不覆盖旧试作目录。

## 当前可用内容

- 婚恋门户首页与九项顶部导航。
- 快速寻找对象与可筛选的匹配大厅。
- 带照片、公开资料和安全提示的用户详情页。
- 登录、资料、照片、交往期待和关系问答组成的统一建档入口。
- 用户与心仪对象 AI 分身聊天的交互页面。
- 真人聊天申请、动态、活动、案例、课堂、个人中心和安全中心页面。
- Fastify 健康检查与公开成员数据接口。

所有人物资料和故事内容均为开发演示数据，不能作为真实用户资料使用。

## 运行

```powershell
npm.cmd install
npm.cmd run dev
```

- 用户端：`http://127.0.0.1:4173/`
- API：`http://127.0.0.1:4174/api/health`

## 验证

```powershell
npm.cmd test
npm.cmd run build
```

## 目录

```text
apps/web/       React 用户端
apps/api/       Fastify 后端接口
packages/shared 前后端共享类型
```
