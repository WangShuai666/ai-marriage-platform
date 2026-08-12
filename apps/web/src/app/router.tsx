import { createBrowserRouter } from "react-router-dom";
import { AppShell } from "../components/AppShell";
import { AvatarChatPage } from "../pages/AvatarChatPage";
import {
  ActivitiesPage,
  AuthPage,
  ClassroomPage,
  MePage,
  MomentsPage,
  SafetyPage,
  StoriesPage,
} from "../pages/ContentPages";
import { FindPage } from "../pages/FindPage";
import { HomePage } from "../pages/HomePage";
import { MatchmakingPage } from "../pages/MatchmakingPage";
import { MemberPage } from "../pages/MemberPage";
import { MessagesPage } from "../pages/MessagesPage";
import { OnboardingPage } from "../pages/OnboardingPage";

export const router = createBrowserRouter([
  {
    element: <AppShell />,
    children: [
      { path: "/", element: <HomePage /> },
      { path: "/find", element: <FindPage /> },
      { path: "/member/:memberId", element: <MemberPage /> },
      { path: "/matchmaking", element: <MatchmakingPage /> },
      { path: "/matchmaking/:memberId/chat", element: <AvatarChatPage /> },
      { path: "/messages", element: <MessagesPage /> },
      { path: "/moments", element: <MomentsPage /> },
      { path: "/activities", element: <ActivitiesPage /> },
      { path: "/stories", element: <StoriesPage /> },
      { path: "/classroom", element: <ClassroomPage /> },
      { path: "/me", element: <MePage /> },
      { path: "/safety", element: <SafetyPage /> },
      { path: "/auth", element: <AuthPage /> },
      { path: "/onboarding", element: <OnboardingPage /> },
    ],
  },
]);
