export type Gender = "男性" | "女性";

export type MaritalStatus = "未婚" | "离异" | "丧偶";

export type RelationshipGoal = "认真交往" | "以结婚为目标" | "先认识了解";

export interface Member {
  id: string;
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
  activeLabel: string;
  verified: boolean;
  featured?: boolean;
}

export interface NavigationItem {
  label: string;
  to: string;
}
