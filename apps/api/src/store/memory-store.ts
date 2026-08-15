import { randomUUID } from "node:crypto";
import type { Store, StoredAvatarProfile, StoredMember } from "./types.js";

const seedMembers: StoredMember[] = [
  {
    id: "lin-wanqing",
    demo: true,
    nickname: "林婉清",
    gender: "女性",
    age: 45,
    city: "上海",
    district: "徐汇",
    job: "教育工作者",
    maritalStatus: "离异",
    goal: "认真交往",
    tags: ["喜欢阅读", "生活规律", "周末徒步"],
    introduction: "在教育行业工作多年，性格温和，也很看重真诚沟通。闲下来喜欢逛书店、做家常菜。",
    photoUrl: "/images/member-lin-v2.jpg",
    activeLabel: "今天活跃",
    verified: true,
    ownerUserId: "00000000-0000-4000-8000-000000000001",
    score: 92,
  },
  {
    id: "zhou-mingyuan",
    demo: true,
    nickname: "周明远",
    gender: "男性",
    age: 49,
    city: "上海",
    district: "浦东",
    job: "工程项目管理",
    maritalStatus: "离异",
    goal: "以结婚为目标",
    tags: ["稳重随和", "摄影", "不吸烟"],
    introduction: "工作和生活都比较稳定，平时喜欢摄影、散步和短途旅行。",
    photoUrl: "/images/member-zhou-v2.jpg",
    activeLabel: "刚刚在线",
    verified: true,
    ownerUserId: "00000000-0000-4000-8000-000000000002",
    score: 88,
  },
  {
    id: "chen-jiayi",
    demo: true,
    nickname: "陈嘉怡",
    gender: "女性",
    age: 42,
    city: "杭州",
    district: "西湖",
    job: "财务管理",
    maritalStatus: "未婚",
    goal: "认真交往",
    tags: ["爱做饭", "看展", "情绪稳定"],
    introduction: "生活简单充实，喜欢做饭、看展和整理家里的花草。",
    photoUrl: "/images/member-chen-v2.jpg",
    activeLabel: "1 小时前活跃",
    verified: true,
    ownerUserId: "00000000-0000-4000-8000-000000000003",
    score: 84,
  },
];

export function createMemoryStore(seed: StoredMember[] = seedMembers): Store {
  const members = new Map(seed.map((member) => [member.id, structuredClone(member)]));
  const seededUsers = seed
    .filter((member) => member.ownerUserId)
    .map((member) => [member.ownerUserId!, { id: member.ownerUserId!, phone: member.id === "lin-wanqing" ? "13900139000" : member.id === "zhou-mingyuan" ? "13900139001" : "13900139002", role: "user" as const, status: "active" as const, createdAt: new Date().toISOString() }] as const);
  const users = new Map(seededUsers);
  const usersByPhone = new Map(seededUsers.map(([id, user]) => [user.phone, id]));
  const avatarProfiles = new Map<string, StoredAvatarProfile>(seed.flatMap((member) => member.ownerUserId ? [[member.ownerUserId, {
    userId: member.ownerUserId,
    version: 1,
    approvedFacts: [
      { topic: "生活习惯", fact: member.introduction },
      { topic: "关系期待", fact: member.goal },
      { topic: "兴趣偏好", fact: member.tags.join("、") },
    ],
    relationshipExpectations: [member.goal],
    boundaries: ["不公开手机号和详细地址", "不替本人作出承诺"],
    unknownResponse: "这个问题没有得到本人明确授权，建议在双方同意真人聊天后再确认。",
    status: "enabled",
    generatedAt: new Date().toISOString(),
    enabledAt: new Date().toISOString(),
  } satisfies StoredAvatarProfile]] : []));

  return {
    users,
    usersByPhone,
    otpRequests: new Map(),
    sessions: new Map(),
    restrictedSessions: new Map(),
    onboardingDrafts: new Map(),
    profiles: new Map(),
    members,
    interests: new Map(),
    matchSkips: new Map(),
    matchFilters: new Map(),
    matchSnapshots: new Map(),
    avatarSessions: new Map(),
    avatarMessages: new Map(),
    avatarReplyFailureTasks: new Map(),
    chatRequests: new Map(),
    conversations: new Map(),
    messages: new Map(),
    messageReceipts: new Map(),
    photos: new Map(),
    avatarProfiles,
    notifications: new Map(),
    reports: new Map(),
    blocks: new Map(),
    accountAppeals: new Map(),
    dataExports: new Map(),
    adminAuditLogs: new Map(),
    maintenanceRuns: new Map(),
  };
}

export function createId(prefix: string): string {
  return randomUUID();
}

export { seedMembers };
