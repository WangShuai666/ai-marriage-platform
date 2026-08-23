--
-- PostgreSQL database dump
--

-- Dumped from database version 16.4
-- Dumped by pg_dump version 16.4

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

--
-- Name: ai_consent_status; Type: TYPE; Schema: public; Owner: -
--

CREATE TYPE public.ai_consent_status AS ENUM (
    'pending',
    'enabled',
    'paused',
    'revoked'
);


--
-- Name: appeal_status; Type: TYPE; Schema: public; Owner: -
--

CREATE TYPE public.appeal_status AS ENUM (
    'pending',
    'reviewing',
    'approved',
    'rejected'
);


--
-- Name: avatar_conversation_status; Type: TYPE; Schema: public; Owner: -
--

CREATE TYPE public.avatar_conversation_status AS ENUM (
    'active',
    'completed',
    'blocked'
);


--
-- Name: avatar_message_sender; Type: TYPE; Schema: public; Owner: -
--

CREATE TYPE public.avatar_message_sender AS ENUM (
    'user',
    'avatar',
    'system'
);


--
-- Name: avatar_profile_version_status; Type: TYPE; Schema: public; Owner: -
--

CREATE TYPE public.avatar_profile_version_status AS ENUM (
    'draft',
    'active',
    'stale',
    'archived'
);


--
-- Name: avatar_reply_failure_status; Type: TYPE; Schema: public; Owner: -
--

CREATE TYPE public.avatar_reply_failure_status AS ENUM (
    'pending',
    'resolved'
);


--
-- Name: chat_request_status; Type: TYPE; Schema: public; Owner: -
--

CREATE TYPE public.chat_request_status AS ENUM (
    'ai_learning',
    'ready',
    'pending',
    'accepted',
    'rejected',
    'expired',
    'blocked'
);


--
-- Name: content_status; Type: TYPE; Schema: public; Owner: -
--

CREATE TYPE public.content_status AS ENUM (
    'draft',
    'published',
    'offline'
);


--
-- Name: content_type; Type: TYPE; Schema: public; Owner: -
--

CREATE TYPE public.content_type AS ENUM (
    'post',
    'event',
    'story',
    'lesson'
);


--
-- Name: conversation_status; Type: TYPE; Schema: public; Owner: -
--

CREATE TYPE public.conversation_status AS ENUM (
    'active',
    'archived',
    'blocked'
);


--
-- Name: data_export_status; Type: TYPE; Schema: public; Owner: -
--

CREATE TYPE public.data_export_status AS ENUM (
    'pending',
    'ready',
    'failed',
    'expired'
);


--
-- Name: gender; Type: TYPE; Schema: public; Owner: -
--

CREATE TYPE public.gender AS ENUM (
    'male',
    'female'
);


--
-- Name: interest_status; Type: TYPE; Schema: public; Owner: -
--

CREATE TYPE public.interest_status AS ENUM (
    'active',
    'removed'
);


--
-- Name: knowledge_governance_status; Type: TYPE; Schema: public; Owner: -
--

CREATE TYPE public.knowledge_governance_status AS ENUM (
    'allowed',
    'sensitive',
    'prohibited'
);


--
-- Name: maintenance_status; Type: TYPE; Schema: public; Owner: -
--

CREATE TYPE public.maintenance_status AS ENUM (
    'running',
    'succeeded',
    'failed'
);


--
-- Name: marital_status; Type: TYPE; Schema: public; Owner: -
--

CREATE TYPE public.marital_status AS ENUM (
    'single',
    'divorced',
    'widowed'
);


--
-- Name: message_moderation_status; Type: TYPE; Schema: public; Owner: -
--

CREATE TYPE public.message_moderation_status AS ENUM (
    'pending',
    'approved',
    'rejected'
);


--
-- Name: message_type; Type: TYPE; Schema: public; Owner: -
--

CREATE TYPE public.message_type AS ENUM (
    'text',
    'system'
);


--
-- Name: moderation_target_type; Type: TYPE; Schema: public; Owner: -
--

CREATE TYPE public.moderation_target_type AS ENUM (
    'photo',
    'profile',
    'message',
    'user'
);


--
-- Name: moderation_task_status; Type: TYPE; Schema: public; Owner: -
--

CREATE TYPE public.moderation_task_status AS ENUM (
    'pending',
    'approved',
    'rejected',
    'escalated'
);


--
-- Name: notification_type; Type: TYPE; Schema: public; Owner: -
--

CREATE TYPE public.notification_type AS ENUM (
    'photo_reviewed',
    'profile_reviewed',
    'chat_request_received',
    'chat_request_accepted',
    'chat_request_rejected',
    'new_message',
    'system'
);


--
-- Name: onboarding_draft_status; Type: TYPE; Schema: public; Owner: -
--

CREATE TYPE public.onboarding_draft_status AS ENUM (
    'in_progress',
    'submitted'
);


--
-- Name: otp_purpose; Type: TYPE; Schema: public; Owner: -
--

CREATE TYPE public.otp_purpose AS ENUM (
    'login',
    'register'
);


--
-- Name: outbox_status; Type: TYPE; Schema: public; Owner: -
--

CREATE TYPE public.outbox_status AS ENUM (
    'pending',
    'processing',
    'processed',
    'failed'
);


--
-- Name: photo_review_status; Type: TYPE; Schema: public; Owner: -
--

CREATE TYPE public.photo_review_status AS ENUM (
    'pending',
    'approved',
    'rejected'
);


--
-- Name: profile_status; Type: TYPE; Schema: public; Owner: -
--

CREATE TYPE public.profile_status AS ENUM (
    'draft',
    'pending_review',
    'approved',
    'rejected'
);


--
-- Name: profile_visibility; Type: TYPE; Schema: public; Owner: -
--

CREATE TYPE public.profile_visibility AS ENUM (
    'private',
    'approved_only',
    'public'
);


--
-- Name: registration_status; Type: TYPE; Schema: public; Owner: -
--

CREATE TYPE public.registration_status AS ENUM (
    'registered',
    'cancelled'
);


--
-- Name: relationship_goal; Type: TYPE; Schema: public; Owner: -
--

CREATE TYPE public.relationship_goal AS ENUM (
    'serious_dating',
    'marriage',
    'get_to_know'
);


--
-- Name: report_status; Type: TYPE; Schema: public; Owner: -
--

CREATE TYPE public.report_status AS ENUM (
    'pending',
    'resolved',
    'dismissed'
);


--
-- Name: suspension_source; Type: TYPE; Schema: public; Owner: -
--

CREATE TYPE public.suspension_source AS ENUM (
    'self',
    'admin'
);


--
-- Name: user_role; Type: TYPE; Schema: public; Owner: -
--

CREATE TYPE public.user_role AS ENUM (
    'user',
    'moderator',
    'admin'
);


--
-- Name: user_status; Type: TYPE; Schema: public; Owner: -
--

CREATE TYPE public.user_status AS ENUM (
    'active',
    'suspended',
    'deleted'
);


SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- Name: _prisma_migrations; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public._prisma_migrations (
    id character varying(36) NOT NULL,
    checksum character varying(64) NOT NULL,
    finished_at timestamp with time zone,
    migration_name character varying(255) NOT NULL,
    logs text,
    rolled_back_at timestamp with time zone,
    started_at timestamp with time zone DEFAULT now() NOT NULL,
    applied_steps_count integer DEFAULT 0 NOT NULL
);


--
-- Name: account_appeals; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.account_appeals (
    id uuid NOT NULL,
    user_id uuid NOT NULL,
    reason character varying(1000) NOT NULL,
    evidence jsonb,
    status public.appeal_status DEFAULT 'pending'::public.appeal_status NOT NULL,
    resolution character varying(1000),
    resolved_by_user_id uuid,
    created_at timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at timestamp(3) without time zone NOT NULL,
    resolved_at timestamp(3) without time zone
);


--
-- Name: admin_audit_logs; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.admin_audit_logs (
    id uuid NOT NULL,
    actor_user_id uuid NOT NULL,
    action character varying(120) NOT NULL,
    target_type character varying(80) NOT NULL,
    target_id character varying(120),
    reason character varying(1000),
    metadata jsonb,
    created_at timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL
);


--
-- Name: avatar_conversations; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.avatar_conversations (
    id uuid NOT NULL,
    user_id uuid NOT NULL,
    target_user_id uuid NOT NULL,
    status public.avatar_conversation_status DEFAULT 'active'::public.avatar_conversation_status NOT NULL,
    completed_topics jsonb,
    started_at timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    last_message_at timestamp(3) without time zone,
    created_at timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at timestamp(3) without time zone NOT NULL
);


--
-- Name: avatar_knowledge_items; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.avatar_knowledge_items (
    id uuid NOT NULL,
    profile_id uuid NOT NULL,
    topic character varying(120) NOT NULL,
    content character varying(2000) NOT NULL,
    source character varying(120) DEFAULT 'manual'::character varying NOT NULL,
    enabled boolean DEFAULT true NOT NULL,
    visibility character varying(40) DEFAULT 'avatar_only'::character varying NOT NULL,
    created_at timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at timestamp(3) without time zone NOT NULL,
    title character varying(120) NOT NULL,
    keywords text[] DEFAULT ARRAY[]::text[] NOT NULL,
    governance_status public.knowledge_governance_status DEFAULT 'allowed'::public.knowledge_governance_status NOT NULL,
    moderation_reason character varying(500),
    revision integer DEFAULT 1 NOT NULL
);


--
-- Name: avatar_messages; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.avatar_messages (
    id uuid NOT NULL,
    conversation_id uuid NOT NULL,
    sender_type public.avatar_message_sender NOT NULL,
    content_ciphertext text NOT NULL,
    model_name character varying(120),
    prompt_version character varying(80),
    moderation_status public.message_moderation_status DEFAULT 'pending'::public.message_moderation_status NOT NULL,
    safety_reason character varying(500),
    latency_ms integer,
    created_at timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    client_message_id character varying(120)
);


--
-- Name: avatar_profile_versions; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.avatar_profile_versions (
    id uuid NOT NULL,
    profile_id uuid NOT NULL,
    version integer NOT NULL,
    summary jsonb NOT NULL,
    forbidden_topics jsonb,
    prompt_version character varying(80) NOT NULL,
    created_at timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    status public.avatar_profile_version_status DEFAULT 'draft'::public.avatar_profile_version_status NOT NULL,
    note character varying(500),
    activated_at timestamp(3) without time zone
);


--
-- Name: avatar_reply_failure_tasks; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.avatar_reply_failure_tasks (
    id uuid NOT NULL,
    session_id uuid NOT NULL,
    user_message_id uuid NOT NULL,
    member_id character varying(120) NOT NULL,
    status public.avatar_reply_failure_status DEFAULT 'pending'::public.avatar_reply_failure_status NOT NULL,
    attempts integer DEFAULT 1 NOT NULL,
    last_error character varying(200),
    resolved_message_id uuid,
    created_at timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at timestamp(3) without time zone NOT NULL,
    resolved_at timestamp(3) without time zone
);


--
-- Name: blocks; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.blocks (
    id uuid NOT NULL,
    blocker_user_id uuid NOT NULL,
    blocked_user_id uuid NOT NULL,
    created_at timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL
);


--
-- Name: chat_requests; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.chat_requests (
    id uuid NOT NULL,
    requester_id uuid NOT NULL,
    target_user_id uuid NOT NULL,
    interest_id uuid,
    source_avatar_conversation_id uuid,
    status public.chat_request_status DEFAULT 'ai_learning'::public.chat_request_status NOT NULL,
    compatibility_score integer,
    compatibility_summary jsonb,
    readiness_reason character varying(500),
    last_evaluated_at timestamp(3) without time zone,
    expires_at timestamp(3) without time zone,
    responded_at timestamp(3) without time zone,
    created_at timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at timestamp(3) without time zone NOT NULL
);


--
-- Name: content_items; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.content_items (
    id uuid NOT NULL,
    type public.content_type NOT NULL,
    status public.content_status DEFAULT 'draft'::public.content_status NOT NULL,
    title character varying(160) NOT NULL,
    summary character varying(500) NOT NULL,
    body text NOT NULL,
    cover_url text,
    location character varying(160),
    event_starts_at timestamp(3) without time zone,
    capacity integer,
    published_at timestamp(3) without time zone,
    created_by_user_id uuid NOT NULL,
    created_at timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at timestamp(3) without time zone NOT NULL,
    tags text[] DEFAULT ARRAY[]::text[] NOT NULL,
    event_ends_at timestamp(3) without time zone,
    offline_at timestamp(3) without time zone,
    image_urls text[] DEFAULT ARRAY[]::text[] NOT NULL
);


--
-- Name: content_likes; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.content_likes (
    id uuid NOT NULL,
    content_id uuid NOT NULL,
    user_id uuid NOT NULL,
    created_at timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL
);


--
-- Name: conversations; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.conversations (
    id uuid NOT NULL,
    chat_request_id uuid,
    user_a_id uuid NOT NULL,
    user_b_id uuid NOT NULL,
    status public.conversation_status DEFAULT 'active'::public.conversation_status NOT NULL,
    started_at timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    archived_at timestamp(3) without time zone,
    created_at timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at timestamp(3) without time zone NOT NULL
);


--
-- Name: data_export_jobs; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.data_export_jobs (
    id uuid NOT NULL,
    user_id uuid NOT NULL,
    status public.data_export_status DEFAULT 'pending'::public.data_export_status NOT NULL,
    object_key character varying(512),
    download_url text,
    payload_ciphertext text,
    error character varying(1000),
    created_at timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    ready_at timestamp(3) without time zone,
    expires_at timestamp(3) without time zone
);


--
-- Name: event_registrations; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.event_registrations (
    id uuid NOT NULL,
    content_id uuid NOT NULL,
    user_id uuid NOT NULL,
    status public.registration_status DEFAULT 'registered'::public.registration_status NOT NULL,
    created_at timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at timestamp(3) without time zone NOT NULL,
    registered_at timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    cancelled_at timestamp(3) without time zone
);


--
-- Name: interests; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.interests (
    id uuid NOT NULL,
    from_user_id uuid NOT NULL,
    to_user_id uuid NOT NULL,
    status public.interest_status DEFAULT 'active'::public.interest_status NOT NULL,
    created_at timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at timestamp(3) without time zone NOT NULL
);


--
-- Name: login_events; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.login_events (
    id uuid NOT NULL,
    user_id uuid NOT NULL,
    session_id uuid,
    success boolean DEFAULT true NOT NULL,
    ip_hash character varying(128),
    user_agent character varying(512),
    created_at timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL
);


--
-- Name: maintenance_runs; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.maintenance_runs (
    id uuid NOT NULL,
    task character varying(120) NOT NULL,
    status public.maintenance_status DEFAULT 'running'::public.maintenance_status NOT NULL,
    triggered_by character varying(120) NOT NULL,
    result jsonb,
    error character varying(1000),
    started_at timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    finished_at timestamp(3) without time zone
);


--
-- Name: match_skips; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.match_skips (
    id uuid NOT NULL,
    user_id uuid NOT NULL,
    target_user_id uuid NOT NULL,
    created_at timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL
);


--
-- Name: match_snapshots; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.match_snapshots (
    id uuid NOT NULL,
    user_id uuid NOT NULL,
    target_user_id uuid NOT NULL,
    algorithm_version character varying(80) NOT NULL,
    score integer NOT NULL,
    reasons jsonb NOT NULL,
    factors jsonb,
    created_at timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL
);


--
-- Name: message_receipts; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.message_receipts (
    id uuid NOT NULL,
    message_id uuid NOT NULL,
    user_id uuid NOT NULL,
    delivered_at timestamp(3) without time zone,
    read_at timestamp(3) without time zone,
    created_at timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL
);


--
-- Name: messages; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.messages (
    id uuid NOT NULL,
    conversation_id uuid NOT NULL,
    sender_id uuid,
    type public.message_type DEFAULT 'text'::public.message_type NOT NULL,
    content_ciphertext text NOT NULL,
    moderation_status public.message_moderation_status DEFAULT 'pending'::public.message_moderation_status NOT NULL,
    moderation_reason character varying(500),
    client_message_id character varying(100),
    sent_at timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    edited_at timestamp(3) without time zone,
    deleted_at timestamp(3) without time zone,
    created_at timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL
);


--
-- Name: model_call_logs; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.model_call_logs (
    id uuid NOT NULL,
    user_id uuid,
    avatar_conversation_id uuid,
    provider character varying(80) NOT NULL,
    model_name character varying(120) NOT NULL,
    prompt_version character varying(80) NOT NULL,
    status character varying(40) NOT NULL,
    latency_ms integer,
    input_tokens integer,
    output_tokens integer,
    error character varying(1000),
    metadata jsonb,
    created_at timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL
);


--
-- Name: moderation_tasks; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.moderation_tasks (
    id uuid NOT NULL,
    target_type public.moderation_target_type NOT NULL,
    target_photo_id uuid,
    target_profile_id uuid,
    target_message_id uuid,
    target_user_id uuid,
    status public.moderation_task_status DEFAULT 'pending'::public.moderation_task_status NOT NULL,
    priority integer DEFAULT 0 NOT NULL,
    assigned_to_user_id uuid,
    decided_by_user_id uuid,
    decision_reason character varying(1000),
    result_metadata jsonb,
    created_at timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at timestamp(3) without time zone NOT NULL,
    resolved_at timestamp(3) without time zone
);


--
-- Name: notifications; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.notifications (
    id uuid NOT NULL,
    user_id uuid NOT NULL,
    type public.notification_type NOT NULL,
    title character varying(120) NOT NULL,
    body character varying(500) NOT NULL,
    related_resource_type character varying(40),
    related_resource_id uuid,
    read_at timestamp(3) without time zone,
    created_at timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL
);


--
-- Name: onboarding_drafts; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.onboarding_drafts (
    id uuid NOT NULL,
    user_id uuid NOT NULL,
    current_step integer DEFAULT 1 NOT NULL,
    status public.onboarding_draft_status DEFAULT 'in_progress'::public.onboarding_draft_status NOT NULL,
    data_ciphertext text NOT NULL,
    created_at timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at timestamp(3) without time zone NOT NULL,
    completed_at timestamp(3) without time zone
);


--
-- Name: otp_requests; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.otp_requests (
    id uuid NOT NULL,
    user_id uuid,
    phone_hash character varying(128) NOT NULL,
    code_hash character varying(128) NOT NULL,
    purpose public.otp_purpose NOT NULL,
    attempts integer DEFAULT 0 NOT NULL,
    expires_at timestamp(3) without time zone NOT NULL,
    used_at timestamp(3) without time zone,
    ip_hash character varying(128),
    created_at timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL
);


--
-- Name: outbox_events; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.outbox_events (
    id uuid NOT NULL,
    aggregate_type character varying(80) NOT NULL,
    aggregate_id character varying(120) NOT NULL,
    event_type character varying(120) NOT NULL,
    payload jsonb NOT NULL,
    status public.outbox_status DEFAULT 'pending'::public.outbox_status NOT NULL,
    attempts integer DEFAULT 0 NOT NULL,
    available_at timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    processed_at timestamp(3) without time zone,
    last_error character varying(1000),
    created_at timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL
);


--
-- Name: photos; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.photos (
    id uuid NOT NULL,
    user_id uuid NOT NULL,
    object_key character varying(512) NOT NULL,
    url text,
    mime_type character varying(80) NOT NULL,
    size_bytes integer NOT NULL,
    width integer,
    height integer,
    is_primary boolean DEFAULT false NOT NULL,
    review_status public.photo_review_status DEFAULT 'pending'::public.photo_review_status NOT NULL,
    review_reason character varying(500),
    reviewed_by_user_id uuid,
    created_at timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at timestamp(3) without time zone NOT NULL,
    uploaded_at timestamp(3) without time zone
);


--
-- Name: profiles; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.profiles (
    id uuid NOT NULL,
    user_id uuid NOT NULL,
    nickname character varying(40) NOT NULL,
    gender public.gender NOT NULL,
    birth_year integer NOT NULL,
    city character varying(80) NOT NULL,
    district character varying(80),
    job_category character varying(80),
    marital_status public.marital_status NOT NULL,
    goal public.relationship_goal NOT NULL,
    introduction character varying(1000),
    tags text[] DEFAULT ARRAY[]::text[],
    preference jsonb,
    profile_status public.profile_status DEFAULT 'draft'::public.profile_status NOT NULL,
    visibility public.profile_visibility DEFAULT 'approved_only'::public.profile_visibility NOT NULL,
    onboarding_draft_status public.onboarding_draft_status,
    onboarding_current_step integer,
    onboarding_draft jsonb,
    onboarding_answers_ciphertext text,
    onboarding_answers_version integer,
    onboarding_completed_at timestamp(3) without time zone,
    ai_profile_version integer DEFAULT 0 NOT NULL,
    ai_profile_summary jsonb,
    ai_forbidden_topics jsonb,
    ai_consent_status public.ai_consent_status DEFAULT 'pending'::public.ai_consent_status NOT NULL,
    ai_generated_at timestamp(3) without time zone,
    ai_approved_at timestamp(3) without time zone,
    created_at timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at timestamp(3) without time zone NOT NULL,
    review_reason character varying(1000)
);


--
-- Name: reports; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.reports (
    id uuid NOT NULL,
    reporter_user_id uuid NOT NULL,
    target_user_id uuid NOT NULL,
    reason character varying(120) NOT NULL,
    description character varying(1000) NOT NULL,
    status public.report_status DEFAULT 'pending'::public.report_status NOT NULL,
    resolution character varying(1000),
    resolved_by_user_id uuid,
    created_at timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at timestamp(3) without time zone NOT NULL,
    target_message_id uuid,
    target_conversation_id uuid,
    target_avatar_conversation_id uuid
);


--
-- Name: saved_match_filters; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.saved_match_filters (
    id uuid NOT NULL,
    user_id uuid NOT NULL,
    name character varying(80) NOT NULL,
    criteria jsonb NOT NULL,
    is_default boolean DEFAULT false NOT NULL,
    created_at timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at timestamp(3) without time zone NOT NULL
);


--
-- Name: sessions; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.sessions (
    id uuid NOT NULL,
    user_id uuid NOT NULL,
    refresh_token_hash character varying(128) NOT NULL,
    user_agent character varying(512),
    ip_hash character varying(128),
    created_at timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    last_used_at timestamp(3) without time zone,
    expires_at timestamp(3) without time zone NOT NULL,
    revoked_at timestamp(3) without time zone
);


--
-- Name: users; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.users (
    id uuid NOT NULL,
    phone_hash character varying(128) NOT NULL,
    phone_encrypted text,
    status public.user_status DEFAULT 'active'::public.user_status NOT NULL,
    role public.user_role DEFAULT 'user'::public.user_role NOT NULL,
    phone_verified boolean DEFAULT false NOT NULL,
    created_at timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at timestamp(3) without time zone NOT NULL,
    last_login_at timestamp(3) without time zone,
    deletion_requested_at timestamp(3) without time zone,
    deletion_scheduled_at timestamp(3) without time zone,
    suspension_source public.suspension_source
);


--
-- Name: _prisma_migrations _prisma_migrations_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public._prisma_migrations
    ADD CONSTRAINT _prisma_migrations_pkey PRIMARY KEY (id);


--
-- Name: account_appeals account_appeals_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.account_appeals
    ADD CONSTRAINT account_appeals_pkey PRIMARY KEY (id);


--
-- Name: admin_audit_logs admin_audit_logs_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.admin_audit_logs
    ADD CONSTRAINT admin_audit_logs_pkey PRIMARY KEY (id);


--
-- Name: avatar_conversations avatar_conversations_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.avatar_conversations
    ADD CONSTRAINT avatar_conversations_pkey PRIMARY KEY (id);


--
-- Name: avatar_knowledge_items avatar_knowledge_items_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.avatar_knowledge_items
    ADD CONSTRAINT avatar_knowledge_items_pkey PRIMARY KEY (id);


--
-- Name: avatar_messages avatar_messages_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.avatar_messages
    ADD CONSTRAINT avatar_messages_pkey PRIMARY KEY (id);


--
-- Name: avatar_profile_versions avatar_profile_versions_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.avatar_profile_versions
    ADD CONSTRAINT avatar_profile_versions_pkey PRIMARY KEY (id);


--
-- Name: avatar_reply_failure_tasks avatar_reply_failure_tasks_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.avatar_reply_failure_tasks
    ADD CONSTRAINT avatar_reply_failure_tasks_pkey PRIMARY KEY (id);


--
-- Name: blocks blocks_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.blocks
    ADD CONSTRAINT blocks_pkey PRIMARY KEY (id);


--
-- Name: chat_requests chat_requests_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.chat_requests
    ADD CONSTRAINT chat_requests_pkey PRIMARY KEY (id);


--
-- Name: content_items content_items_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.content_items
    ADD CONSTRAINT content_items_pkey PRIMARY KEY (id);


--
-- Name: content_likes content_likes_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.content_likes
    ADD CONSTRAINT content_likes_pkey PRIMARY KEY (id);


--
-- Name: conversations conversations_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.conversations
    ADD CONSTRAINT conversations_pkey PRIMARY KEY (id);


--
-- Name: data_export_jobs data_export_jobs_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.data_export_jobs
    ADD CONSTRAINT data_export_jobs_pkey PRIMARY KEY (id);


--
-- Name: event_registrations event_registrations_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.event_registrations
    ADD CONSTRAINT event_registrations_pkey PRIMARY KEY (id);


--
-- Name: interests interests_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.interests
    ADD CONSTRAINT interests_pkey PRIMARY KEY (id);


--
-- Name: login_events login_events_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.login_events
    ADD CONSTRAINT login_events_pkey PRIMARY KEY (id);


--
-- Name: maintenance_runs maintenance_runs_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.maintenance_runs
    ADD CONSTRAINT maintenance_runs_pkey PRIMARY KEY (id);


--
-- Name: match_skips match_skips_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.match_skips
    ADD CONSTRAINT match_skips_pkey PRIMARY KEY (id);


--
-- Name: match_snapshots match_snapshots_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.match_snapshots
    ADD CONSTRAINT match_snapshots_pkey PRIMARY KEY (id);


--
-- Name: message_receipts message_receipts_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.message_receipts
    ADD CONSTRAINT message_receipts_pkey PRIMARY KEY (id);


--
-- Name: messages messages_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.messages
    ADD CONSTRAINT messages_pkey PRIMARY KEY (id);


--
-- Name: model_call_logs model_call_logs_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.model_call_logs
    ADD CONSTRAINT model_call_logs_pkey PRIMARY KEY (id);


--
-- Name: moderation_tasks moderation_tasks_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.moderation_tasks
    ADD CONSTRAINT moderation_tasks_pkey PRIMARY KEY (id);


--
-- Name: notifications notifications_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.notifications
    ADD CONSTRAINT notifications_pkey PRIMARY KEY (id);


--
-- Name: onboarding_drafts onboarding_drafts_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.onboarding_drafts
    ADD CONSTRAINT onboarding_drafts_pkey PRIMARY KEY (id);


--
-- Name: otp_requests otp_requests_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.otp_requests
    ADD CONSTRAINT otp_requests_pkey PRIMARY KEY (id);


--
-- Name: outbox_events outbox_events_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.outbox_events
    ADD CONSTRAINT outbox_events_pkey PRIMARY KEY (id);


--
-- Name: photos photos_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.photos
    ADD CONSTRAINT photos_pkey PRIMARY KEY (id);


--
-- Name: profiles profiles_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.profiles
    ADD CONSTRAINT profiles_pkey PRIMARY KEY (id);


--
-- Name: reports reports_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.reports
    ADD CONSTRAINT reports_pkey PRIMARY KEY (id);


--
-- Name: saved_match_filters saved_match_filters_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.saved_match_filters
    ADD CONSTRAINT saved_match_filters_pkey PRIMARY KEY (id);


--
-- Name: sessions sessions_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.sessions
    ADD CONSTRAINT sessions_pkey PRIMARY KEY (id);


--
-- Name: users users_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_pkey PRIMARY KEY (id);


--
-- Name: account_appeals_status_created_at_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX account_appeals_status_created_at_idx ON public.account_appeals USING btree (status, created_at);


--
-- Name: account_appeals_user_id_created_at_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX account_appeals_user_id_created_at_idx ON public.account_appeals USING btree (user_id, created_at);


--
-- Name: admin_audit_logs_actor_user_id_created_at_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX admin_audit_logs_actor_user_id_created_at_idx ON public.admin_audit_logs USING btree (actor_user_id, created_at);


--
-- Name: admin_audit_logs_target_type_target_id_created_at_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX admin_audit_logs_target_type_target_id_created_at_idx ON public.admin_audit_logs USING btree (target_type, target_id, created_at);


--
-- Name: avatar_conversations_user_id_status_last_message_at_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX avatar_conversations_user_id_status_last_message_at_idx ON public.avatar_conversations USING btree (user_id, status, last_message_at);


--
-- Name: avatar_conversations_user_id_target_user_id_created_at_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX avatar_conversations_user_id_target_user_id_created_at_idx ON public.avatar_conversations USING btree (user_id, target_user_id, created_at);


--
-- Name: avatar_knowledge_items_profile_id_enabled_updated_at_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX avatar_knowledge_items_profile_id_enabled_updated_at_idx ON public.avatar_knowledge_items USING btree (profile_id, enabled, updated_at);


--
-- Name: avatar_messages_conversation_id_client_message_id_sender_type_k; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX avatar_messages_conversation_id_client_message_id_sender_type_k ON public.avatar_messages USING btree (conversation_id, client_message_id, sender_type);


--
-- Name: avatar_messages_conversation_id_created_at_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX avatar_messages_conversation_id_created_at_idx ON public.avatar_messages USING btree (conversation_id, created_at);


--
-- Name: avatar_profile_versions_profile_id_created_at_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX avatar_profile_versions_profile_id_created_at_idx ON public.avatar_profile_versions USING btree (profile_id, created_at);


--
-- Name: avatar_profile_versions_profile_id_version_key; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX avatar_profile_versions_profile_id_version_key ON public.avatar_profile_versions USING btree (profile_id, version);


--
-- Name: avatar_reply_failure_tasks_resolved_message_id_key; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX avatar_reply_failure_tasks_resolved_message_id_key ON public.avatar_reply_failure_tasks USING btree (resolved_message_id);


--
-- Name: avatar_reply_failure_tasks_session_id_created_at_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX avatar_reply_failure_tasks_session_id_created_at_idx ON public.avatar_reply_failure_tasks USING btree (session_id, created_at);


--
-- Name: avatar_reply_failure_tasks_status_created_at_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX avatar_reply_failure_tasks_status_created_at_idx ON public.avatar_reply_failure_tasks USING btree (status, created_at);


--
-- Name: avatar_reply_failure_tasks_user_message_id_key; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX avatar_reply_failure_tasks_user_message_id_key ON public.avatar_reply_failure_tasks USING btree (user_message_id);


--
-- Name: blocks_blocked_user_id_created_at_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX blocks_blocked_user_id_created_at_idx ON public.blocks USING btree (blocked_user_id, created_at);


--
-- Name: blocks_blocker_user_id_blocked_user_id_key; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX blocks_blocker_user_id_blocked_user_id_key ON public.blocks USING btree (blocker_user_id, blocked_user_id);


--
-- Name: chat_requests_interest_id_key; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX chat_requests_interest_id_key ON public.chat_requests USING btree (interest_id);


--
-- Name: chat_requests_requester_id_target_user_id_key; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX chat_requests_requester_id_target_user_id_key ON public.chat_requests USING btree (requester_id, target_user_id);


--
-- Name: chat_requests_target_user_id_status_created_at_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX chat_requests_target_user_id_status_created_at_idx ON public.chat_requests USING btree (target_user_id, status, created_at);


--
-- Name: content_items_type_status_published_at_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX content_items_type_status_published_at_idx ON public.content_items USING btree (type, status, published_at);


--
-- Name: content_likes_content_id_user_id_key; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX content_likes_content_id_user_id_key ON public.content_likes USING btree (content_id, user_id);


--
-- Name: content_likes_user_id_created_at_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX content_likes_user_id_created_at_idx ON public.content_likes USING btree (user_id, created_at);


--
-- Name: conversations_chat_request_id_key; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX conversations_chat_request_id_key ON public.conversations USING btree (chat_request_id);


--
-- Name: conversations_user_a_id_status_updated_at_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX conversations_user_a_id_status_updated_at_idx ON public.conversations USING btree (user_a_id, status, updated_at);


--
-- Name: conversations_user_a_id_user_b_id_key; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX conversations_user_a_id_user_b_id_key ON public.conversations USING btree (user_a_id, user_b_id);


--
-- Name: conversations_user_b_id_status_updated_at_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX conversations_user_b_id_status_updated_at_idx ON public.conversations USING btree (user_b_id, status, updated_at);


--
-- Name: data_export_jobs_status_expires_at_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX data_export_jobs_status_expires_at_idx ON public.data_export_jobs USING btree (status, expires_at);


--
-- Name: data_export_jobs_user_id_created_at_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX data_export_jobs_user_id_created_at_idx ON public.data_export_jobs USING btree (user_id, created_at);


--
-- Name: event_registrations_content_id_user_id_key; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX event_registrations_content_id_user_id_key ON public.event_registrations USING btree (content_id, user_id);


--
-- Name: event_registrations_user_id_status_created_at_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX event_registrations_user_id_status_created_at_idx ON public.event_registrations USING btree (user_id, status, created_at);


--
-- Name: interests_from_user_id_to_user_id_key; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX interests_from_user_id_to_user_id_key ON public.interests USING btree (from_user_id, to_user_id);


--
-- Name: interests_to_user_id_status_created_at_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX interests_to_user_id_status_created_at_idx ON public.interests USING btree (to_user_id, status, created_at);


--
-- Name: login_events_user_id_created_at_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX login_events_user_id_created_at_idx ON public.login_events USING btree (user_id, created_at);


--
-- Name: maintenance_runs_status_started_at_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX maintenance_runs_status_started_at_idx ON public.maintenance_runs USING btree (status, started_at);


--
-- Name: maintenance_runs_task_started_at_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX maintenance_runs_task_started_at_idx ON public.maintenance_runs USING btree (task, started_at);


--
-- Name: match_skips_user_id_created_at_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX match_skips_user_id_created_at_idx ON public.match_skips USING btree (user_id, created_at);


--
-- Name: match_skips_user_id_target_user_id_key; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX match_skips_user_id_target_user_id_key ON public.match_skips USING btree (user_id, target_user_id);


--
-- Name: match_snapshots_target_user_id_created_at_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX match_snapshots_target_user_id_created_at_idx ON public.match_snapshots USING btree (target_user_id, created_at);


--
-- Name: match_snapshots_user_id_score_created_at_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX match_snapshots_user_id_score_created_at_idx ON public.match_snapshots USING btree (user_id, score, created_at);


--
-- Name: message_receipts_message_id_user_id_key; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX message_receipts_message_id_user_id_key ON public.message_receipts USING btree (message_id, user_id);


--
-- Name: message_receipts_user_id_read_at_created_at_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX message_receipts_user_id_read_at_created_at_idx ON public.message_receipts USING btree (user_id, read_at, created_at);


--
-- Name: messages_conversation_id_sender_id_client_message_id_key; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX messages_conversation_id_sender_id_client_message_id_key ON public.messages USING btree (conversation_id, sender_id, client_message_id);


--
-- Name: messages_conversation_id_sent_at_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX messages_conversation_id_sent_at_idx ON public.messages USING btree (conversation_id, sent_at);


--
-- Name: messages_sender_id_created_at_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX messages_sender_id_created_at_idx ON public.messages USING btree (sender_id, created_at);


--
-- Name: model_call_logs_status_created_at_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX model_call_logs_status_created_at_idx ON public.model_call_logs USING btree (status, created_at);


--
-- Name: model_call_logs_user_id_created_at_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX model_call_logs_user_id_created_at_idx ON public.model_call_logs USING btree (user_id, created_at);


--
-- Name: moderation_tasks_status_priority_created_at_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX moderation_tasks_status_priority_created_at_idx ON public.moderation_tasks USING btree (status, priority, created_at);


--
-- Name: moderation_tasks_target_type_status_created_at_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX moderation_tasks_target_type_status_created_at_idx ON public.moderation_tasks USING btree (target_type, status, created_at);


--
-- Name: notifications_user_id_read_at_created_at_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX notifications_user_id_read_at_created_at_idx ON public.notifications USING btree (user_id, read_at, created_at);


--
-- Name: onboarding_drafts_status_updated_at_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX onboarding_drafts_status_updated_at_idx ON public.onboarding_drafts USING btree (status, updated_at);


--
-- Name: onboarding_drafts_user_id_key; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX onboarding_drafts_user_id_key ON public.onboarding_drafts USING btree (user_id);


--
-- Name: otp_requests_expires_at_used_at_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX otp_requests_expires_at_used_at_idx ON public.otp_requests USING btree (expires_at, used_at);


--
-- Name: otp_requests_phone_hash_purpose_created_at_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX otp_requests_phone_hash_purpose_created_at_idx ON public.otp_requests USING btree (phone_hash, purpose, created_at);


--
-- Name: outbox_events_status_available_at_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX outbox_events_status_available_at_idx ON public.outbox_events USING btree (status, available_at);


--
-- Name: photos_object_key_key; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX photos_object_key_key ON public.photos USING btree (object_key);


--
-- Name: photos_user_id_review_status_is_primary_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX photos_user_id_review_status_is_primary_idx ON public.photos USING btree (user_id, review_status, is_primary);


--
-- Name: profiles_gender_birth_year_marital_status_goal_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX profiles_gender_birth_year_marital_status_goal_idx ON public.profiles USING btree (gender, birth_year, marital_status, goal);


--
-- Name: profiles_profile_status_visibility_city_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX profiles_profile_status_visibility_city_idx ON public.profiles USING btree (profile_status, visibility, city);


--
-- Name: profiles_user_id_key; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX profiles_user_id_key ON public.profiles USING btree (user_id);


--
-- Name: reports_status_created_at_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX reports_status_created_at_idx ON public.reports USING btree (status, created_at);


--
-- Name: reports_target_user_id_status_created_at_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX reports_target_user_id_status_created_at_idx ON public.reports USING btree (target_user_id, status, created_at);


--
-- Name: saved_match_filters_user_id_updated_at_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX saved_match_filters_user_id_updated_at_idx ON public.saved_match_filters USING btree (user_id, updated_at);


--
-- Name: sessions_refresh_token_hash_key; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX sessions_refresh_token_hash_key ON public.sessions USING btree (refresh_token_hash);


--
-- Name: sessions_user_id_revoked_at_expires_at_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX sessions_user_id_revoked_at_expires_at_idx ON public.sessions USING btree (user_id, revoked_at, expires_at);


--
-- Name: users_phone_hash_key; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX users_phone_hash_key ON public.users USING btree (phone_hash);


--
-- Name: users_status_created_at_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX users_status_created_at_idx ON public.users USING btree (status, created_at);


--
-- Name: avatar_conversations avatar_conversations_target_user_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.avatar_conversations
    ADD CONSTRAINT avatar_conversations_target_user_id_fkey FOREIGN KEY (target_user_id) REFERENCES public.users(id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: avatar_conversations avatar_conversations_user_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.avatar_conversations
    ADD CONSTRAINT avatar_conversations_user_id_fkey FOREIGN KEY (user_id) REFERENCES public.users(id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: avatar_knowledge_items avatar_knowledge_items_profile_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.avatar_knowledge_items
    ADD CONSTRAINT avatar_knowledge_items_profile_id_fkey FOREIGN KEY (profile_id) REFERENCES public.profiles(id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: avatar_messages avatar_messages_conversation_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.avatar_messages
    ADD CONSTRAINT avatar_messages_conversation_id_fkey FOREIGN KEY (conversation_id) REFERENCES public.avatar_conversations(id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: avatar_profile_versions avatar_profile_versions_profile_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.avatar_profile_versions
    ADD CONSTRAINT avatar_profile_versions_profile_id_fkey FOREIGN KEY (profile_id) REFERENCES public.profiles(id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: avatar_reply_failure_tasks avatar_reply_failure_tasks_resolved_message_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.avatar_reply_failure_tasks
    ADD CONSTRAINT avatar_reply_failure_tasks_resolved_message_id_fkey FOREIGN KEY (resolved_message_id) REFERENCES public.avatar_messages(id) ON UPDATE CASCADE ON DELETE SET NULL;


--
-- Name: avatar_reply_failure_tasks avatar_reply_failure_tasks_session_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.avatar_reply_failure_tasks
    ADD CONSTRAINT avatar_reply_failure_tasks_session_id_fkey FOREIGN KEY (session_id) REFERENCES public.avatar_conversations(id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: avatar_reply_failure_tasks avatar_reply_failure_tasks_user_message_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.avatar_reply_failure_tasks
    ADD CONSTRAINT avatar_reply_failure_tasks_user_message_id_fkey FOREIGN KEY (user_message_id) REFERENCES public.avatar_messages(id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: blocks blocks_blocked_user_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.blocks
    ADD CONSTRAINT blocks_blocked_user_id_fkey FOREIGN KEY (blocked_user_id) REFERENCES public.users(id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: blocks blocks_blocker_user_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.blocks
    ADD CONSTRAINT blocks_blocker_user_id_fkey FOREIGN KEY (blocker_user_id) REFERENCES public.users(id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: chat_requests chat_requests_interest_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.chat_requests
    ADD CONSTRAINT chat_requests_interest_id_fkey FOREIGN KEY (interest_id) REFERENCES public.interests(id) ON UPDATE CASCADE ON DELETE SET NULL;


--
-- Name: chat_requests chat_requests_requester_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.chat_requests
    ADD CONSTRAINT chat_requests_requester_id_fkey FOREIGN KEY (requester_id) REFERENCES public.users(id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: chat_requests chat_requests_source_avatar_conversation_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.chat_requests
    ADD CONSTRAINT chat_requests_source_avatar_conversation_id_fkey FOREIGN KEY (source_avatar_conversation_id) REFERENCES public.avatar_conversations(id) ON UPDATE CASCADE ON DELETE SET NULL;


--
-- Name: chat_requests chat_requests_target_user_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.chat_requests
    ADD CONSTRAINT chat_requests_target_user_id_fkey FOREIGN KEY (target_user_id) REFERENCES public.users(id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: content_likes content_likes_content_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.content_likes
    ADD CONSTRAINT content_likes_content_id_fkey FOREIGN KEY (content_id) REFERENCES public.content_items(id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: conversations conversations_chat_request_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.conversations
    ADD CONSTRAINT conversations_chat_request_id_fkey FOREIGN KEY (chat_request_id) REFERENCES public.chat_requests(id) ON UPDATE CASCADE ON DELETE SET NULL;


--
-- Name: conversations conversations_user_a_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.conversations
    ADD CONSTRAINT conversations_user_a_id_fkey FOREIGN KEY (user_a_id) REFERENCES public.users(id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: conversations conversations_user_b_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.conversations
    ADD CONSTRAINT conversations_user_b_id_fkey FOREIGN KEY (user_b_id) REFERENCES public.users(id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: event_registrations event_registrations_content_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.event_registrations
    ADD CONSTRAINT event_registrations_content_id_fkey FOREIGN KEY (content_id) REFERENCES public.content_items(id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: interests interests_from_user_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.interests
    ADD CONSTRAINT interests_from_user_id_fkey FOREIGN KEY (from_user_id) REFERENCES public.users(id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: interests interests_to_user_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.interests
    ADD CONSTRAINT interests_to_user_id_fkey FOREIGN KEY (to_user_id) REFERENCES public.users(id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: message_receipts message_receipts_message_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.message_receipts
    ADD CONSTRAINT message_receipts_message_id_fkey FOREIGN KEY (message_id) REFERENCES public.messages(id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: messages messages_conversation_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.messages
    ADD CONSTRAINT messages_conversation_id_fkey FOREIGN KEY (conversation_id) REFERENCES public.conversations(id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: messages messages_sender_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.messages
    ADD CONSTRAINT messages_sender_id_fkey FOREIGN KEY (sender_id) REFERENCES public.users(id) ON UPDATE CASCADE ON DELETE SET NULL;


--
-- Name: moderation_tasks moderation_tasks_assigned_to_user_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.moderation_tasks
    ADD CONSTRAINT moderation_tasks_assigned_to_user_id_fkey FOREIGN KEY (assigned_to_user_id) REFERENCES public.users(id) ON UPDATE CASCADE ON DELETE SET NULL;


--
-- Name: moderation_tasks moderation_tasks_decided_by_user_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.moderation_tasks
    ADD CONSTRAINT moderation_tasks_decided_by_user_id_fkey FOREIGN KEY (decided_by_user_id) REFERENCES public.users(id) ON UPDATE CASCADE ON DELETE SET NULL;


--
-- Name: moderation_tasks moderation_tasks_target_message_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.moderation_tasks
    ADD CONSTRAINT moderation_tasks_target_message_id_fkey FOREIGN KEY (target_message_id) REFERENCES public.messages(id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: moderation_tasks moderation_tasks_target_photo_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.moderation_tasks
    ADD CONSTRAINT moderation_tasks_target_photo_id_fkey FOREIGN KEY (target_photo_id) REFERENCES public.photos(id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: moderation_tasks moderation_tasks_target_profile_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.moderation_tasks
    ADD CONSTRAINT moderation_tasks_target_profile_id_fkey FOREIGN KEY (target_profile_id) REFERENCES public.profiles(id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: moderation_tasks moderation_tasks_target_user_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.moderation_tasks
    ADD CONSTRAINT moderation_tasks_target_user_id_fkey FOREIGN KEY (target_user_id) REFERENCES public.users(id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: notifications notifications_user_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.notifications
    ADD CONSTRAINT notifications_user_id_fkey FOREIGN KEY (user_id) REFERENCES public.users(id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: onboarding_drafts onboarding_drafts_user_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.onboarding_drafts
    ADD CONSTRAINT onboarding_drafts_user_id_fkey FOREIGN KEY (user_id) REFERENCES public.users(id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: otp_requests otp_requests_user_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.otp_requests
    ADD CONSTRAINT otp_requests_user_id_fkey FOREIGN KEY (user_id) REFERENCES public.users(id) ON UPDATE CASCADE ON DELETE SET NULL;


--
-- Name: photos photos_reviewed_by_user_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.photos
    ADD CONSTRAINT photos_reviewed_by_user_id_fkey FOREIGN KEY (reviewed_by_user_id) REFERENCES public.users(id) ON UPDATE CASCADE ON DELETE SET NULL;


--
-- Name: photos photos_user_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.photos
    ADD CONSTRAINT photos_user_id_fkey FOREIGN KEY (user_id) REFERENCES public.users(id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: profiles profiles_user_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.profiles
    ADD CONSTRAINT profiles_user_id_fkey FOREIGN KEY (user_id) REFERENCES public.users(id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: reports reports_reporter_user_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.reports
    ADD CONSTRAINT reports_reporter_user_id_fkey FOREIGN KEY (reporter_user_id) REFERENCES public.users(id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: reports reports_resolved_by_user_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.reports
    ADD CONSTRAINT reports_resolved_by_user_id_fkey FOREIGN KEY (resolved_by_user_id) REFERENCES public.users(id) ON UPDATE CASCADE ON DELETE SET NULL;


--
-- Name: reports reports_target_user_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.reports
    ADD CONSTRAINT reports_target_user_id_fkey FOREIGN KEY (target_user_id) REFERENCES public.users(id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: sessions sessions_user_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.sessions
    ADD CONSTRAINT sessions_user_id_fkey FOREIGN KEY (user_id) REFERENCES public.users(id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- PostgreSQL database dump complete
--

