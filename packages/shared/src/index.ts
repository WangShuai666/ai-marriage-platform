export type Gender = "男性" | "女性";

export type MaritalStatus = "未婚" | "离异" | "丧偶";

export type RelationshipGoal = "认真交往" | "以结婚为目标" | "先认识了解";

export type ISODateString = string;

export type UserStatus = "active" | "suspended" | "deleted";

export type UserRole = "user" | "moderator" | "admin";

export type OtpPurpose = "login" | "register";

export type ProfileStatus = "draft" | "pending_review" | "approved" | "rejected";

export type ProfileVisibility = "private" | "approved_only" | "public";

export type PhotoReviewStatus = "pending" | "approved" | "rejected";

export type AvatarProfileStatus = "pending" | "enabled" | "paused" | "revoked";

export type CompatibilityReadiness = "learning" | "ready";

export type ReportStatus = "pending" | "resolved" | "dismissed";

export type InterestStatus = "active" | "removed";

export type NotificationType =
  | "photo_reviewed"
  | "profile_reviewed"
  | "chat_request_received"
  | "chat_request_accepted"
  | "chat_request_rejected"
  | "new_message"
  | "system";

export type OnboardingDraftStatus = "in_progress" | "submitted";

export const relationshipQuestionGroups = [
  { title: "沟通", questions: ["出现分歧时，你通常怎样处理？", "你平时更习惯怎样表达关心？", "当你需要独处时，会怎样告诉对方？"] },
  { title: "生活", questions: ["你理想中的周末是什么样的？", "你的日常作息和生活节奏是怎样的？", "你希望两个人怎样分担家务？"] },
  { title: "未来", questions: ["未来几年是否愿意为关系调整城市？", "你期待三到五年后的生活是什么样的？", "你希望两个人怎样商量储蓄和日常开支？"] },
  { title: "家庭", questions: ["你希望怎样与双方父母相处？", "你对是否要孩子或与子女相处有什么想法？", "节假日和重要家庭安排，你希望怎样协商？"] },
  { title: "边界", questions: ["哪些行为是你明确不能接受的？", "你希望彼此保留哪些个人空间？", "你最希望对方先了解你的哪一面？"] },
] as const;

export const relationshipQuestions = relationshipQuestionGroups.flatMap((group) => group.questions);

export interface AuthUser {
  id: string;
  status: UserStatus;
  role: UserRole;
  phoneVerified: boolean;
  profileCompleted: boolean;
  createdAt: ISODateString;
  lastLoginAt: ISODateString | null;
}

export interface AuthSession {
  id: string;
  userId: string;
  accessToken: string;
  expiresAt: ISODateString;
  refreshExpiresAt: ISODateString;
}

export interface MatchPreference {
  genders: Gender[];
  minAge: number | null;
  maxAge: number | null;
  cities: string[];
  maritalStatuses: MaritalStatus[];
  goals: RelationshipGoal[];
  acceptsLongDistance: boolean;
}

export interface Profile {
  id: string;
  userId: string;
  nickname: string;
  gender: Gender;
  birthYear: number;
  city: string;
  district: string | null;
  jobCategory: string | null;
  maritalStatus: MaritalStatus;
  goal: RelationshipGoal;
  introduction: string | null;
  tags: string[];
  preference: MatchPreference;
  profileStatus: ProfileStatus;
  visibility: ProfileVisibility;
  updatedAt: ISODateString;
}

export interface Photo {
  id: string;
  userId: string;
  filename: string;
  url: string;
  objectKey: string;
  mimeType: string;
  sizeBytes: number;
  isPrimary: boolean;
  reviewStatus: PhotoReviewStatus;
  reviewReason: string | null;
  createdAt: ISODateString;
  updatedAt: ISODateString;
}

export interface AvatarApprovedFact {
  topic: string;
  fact: string;
}

export interface AvatarProfile {
  userId: string;
  version: number;
  approvedFacts: AvatarApprovedFact[];
  relationshipExpectations: string[];
  boundaries: string[];
  unknownResponse: string;
  status: AvatarProfileStatus;
  generatedAt: ISODateString;
  enabledAt: ISODateString | null;
}

export interface Member {
  id: string;
  userId?: string;
  demo?: boolean;
  nickname: string;
  gender: Gender;
  age: number;
  city: string;
  district: string;
  job: string;
  maritalStatus: MaritalStatus;
  goal: RelationshipGoal;
  tags: string[];
  introduction: string;
  photoUrl: string;
  photoUrls?: string[];
  activeLabel: string;
  smokingStatus?: string;
  childrenStatus?: string;
  joinedAt?: ISODateString;
  lastActiveAt?: ISODateString;
  verified: boolean;
  featured?: boolean;
}

export type LobbyMemberStatus = "new" | "reviewing" | "verified";

export interface IncompleteLobbyMember {
  id: string;
  lobbyStatus: "new" | "reviewing";
  nickname: string;
  activeLabel: string;
  joinedAt?: ISODateString;
  verified: false;
  gender?: Gender;
  age?: number;
  city?: string;
  district?: string;
  job?: string;
  maritalStatus?: MaritalStatus;
  goal?: RelationshipGoal;
}

export type LobbyMember = (Member & { lobbyStatus: "verified" }) | IncompleteLobbyMember;

export interface Recommendation {
  member: Member;
  score: number;
  reasons: string[];
}

export interface Interest {
  id: string;
  fromUserId: string;
  toUserId: string;
  status: InterestStatus;
  createdAt: ISODateString;
  updatedAt: ISODateString;
}

export interface Notification {
  id: string;
  userId: string;
  type: NotificationType;
  title: string;
  body: string;
  relatedResourceType: "member" | "photo" | "profile" | "chat_request" | "conversation" | "report" | null;
  relatedResourceId: string | null;
  readAt: ISODateString | null;
  createdAt: ISODateString;
}

export interface CompatibilityAnalysis {
  readiness: CompatibilityReadiness;
  canRequestChat: boolean;
  score: number;
  completedTopics: string[];
  commonPoints: string[];
  discussionTopics: string[];
  summary: string;
}

export interface Report {
  id: string;
  reporterUserId: string;
  targetUserId: string;
  targetAvatarSessionId: string | null;
  targetConversationId: string | null;
  targetMessageId: string | null;
  reason: string;
  description: string;
  status: ReportStatus;
  resolution: string | null;
  resolvedByUserId: string | null;
  createdAt: ISODateString;
  updatedAt: ISODateString;
}

export interface Block {
  id: string;
  blockerUserId: string;
  blockedUserId: string;
  createdAt: ISODateString;
}

export interface BlockListItem extends Block {
  member?: Member;
}

export interface AdminModerationProfile {
  userId: string;
  nickname: string;
  gender: string;
  birthYear: number;
  city: string;
  district: string;
  job: string;
  maritalStatus: string;
  goal: string;
  introduction: string;
  profileStatus: ProfileStatus;
  updatedAt: ISODateString;
}

export interface AdminModeration {
  profiles: AdminModerationProfile[];
  photos: Photo[];
}

export interface OnboardingDraft {
  id: string;
  userId: string;
  currentStep: number;
  status: OnboardingDraftStatus;
  nickname: string | null;
  gender: Gender | null;
  birthYear: number | null;
  city: string | null;
  district: string | null;
  jobCategory: string | null;
  maritalStatus: MaritalStatus | null;
  goal: RelationshipGoal | null;
  introduction: string | null;
  tags: string[];
  answers: Record<string, string>;
  photoIds: string[];
  updatedAt: ISODateString;
  completedAt: ISODateString | null;
}

export type AvatarSessionStatus = "active" | "paused";

export interface AvatarSession {
  id: string;
  memberId: string;
  completedTopics: string[];
  completedTopicCount: number;
  requiredTopicCount: number;
  canRequestChat: boolean;
  status: AvatarSessionStatus;
}

export interface AvatarMessage {
  id: string;
  sessionId: string;
  sender: "user" | "avatar";
  text: string;
  clientMessageId?: string | null;
  topic: string | null;
  createdAt: ISODateString;
}

export type AvatarReplyFailureStatus = "pending" | "resolved";

export interface AvatarReplyFailureTask {
  id: string;
  sessionId: string;
  userMessageId: string;
  memberId: string;
  status: AvatarReplyFailureStatus;
  attempts: number;
  lastError: string | null;
  resolvedMessageId: string | null;
  createdAt: ISODateString;
  updatedAt: ISODateString;
  resolvedAt: ISODateString | null;
}

export type ChatRequestStatus = "pending" | "accepted" | "rejected" | "expired";

export interface ChatRequest {
  id: string;
  avatarSessionId: string;
  fromUserId: string;
  toUserId: string;
  memberId: string;
  status: ChatRequestStatus;
  expiresAt: ISODateString | null;
  createdAt: ISODateString;
  updatedAt: ISODateString;
  member?: Member;
}

export type ConversationStatus = "active" | "archived" | "blocked";

export interface Conversation {
  id: string;
  chatRequestId: string;
  participantIds: string[];
  status: ConversationStatus;
  archivedAt?: ISODateString | null;
  createdAt: ISODateString;
  lastMessage?: Pick<Message, "senderId" | "text" | "createdAt" | "deletedAt"> | null;
  unreadCount?: number;
}

export interface Message {
  id: string;
  conversationId: string;
  senderId: string;
  text: string;
  clientMessageId: string | null;
  deletedAt?: ISODateString | null;
  createdAt: ISODateString;
  receipt?: MessageReceipt | null;
}

export interface MessageReceipt {
  id: string;
  messageId: string;
  userId: string;
  deliveredAt: ISODateString | null;
  readAt: ISODateString | null;
  createdAt: ISODateString;
}

export interface AccountSession {
  id: string;
  userId: string;
  expiresAt: number;
  userAgent: string;
  createdAt: ISODateString;
  lastUsedAt: ISODateString;
  current: boolean;
}

export type AppealStatus = "pending" | "reviewing" | "approved" | "rejected";
export interface AccountAppeal {
  id: string;
  userId: string;
  reason: string;
  evidence: string[];
  status: AppealStatus;
  resolution: string | null;
  createdAt: ISODateString;
  updatedAt: ISODateString;
}

export type DataExportStatus = "pending" | "ready" | "failed" | "expired";
export interface DataExportJob {
  id: string;
  userId: string;
  status: DataExportStatus;
  createdAt: ISODateString;
  readyAt: ISODateString | null;
  expiresAt: ISODateString | null;
}

export interface SavedMatchFilter {
  id: string;
  userId: string;
  name: string;
  criteria: Record<string, unknown>;
  isDefault: boolean;
  createdAt: ISODateString;
  updatedAt: ISODateString;
}

export type ContentItemType = "article" | "event";
export type ContentItemStatus = "draft" | "published" | "offline";
export interface ContentItem {
  id: string;
  type: ContentItemType;
  status: ContentItemStatus;
  title: string;
  summary: string;
  body: string;
  tags: string[];
  coverImageUrl: string | null;
  imageUrls?: string[];
  authorId: string;
  likeCount: number;
  registrationCount: number;
  event: { startsAt: number; endsAt: number; location: string; capacity: number; remainingCapacity: number } | null;
  createdAt: number;
  updatedAt: number;
  publishedAt: number | null;
  offlineAt: number | null;
}

export interface NavigationItem {
  label: string;
  to: string;
}

export * from "./contracts.js";
