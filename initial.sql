--
-- PostgreSQL database dump
--

\restrict 7tc8kSkNTkiAO7ejYwJ9W8oujVYO2PMgZV6ZhgrayMDIyFb1NXVgyGlxWDr0tuZ

-- Dumped from database version 16.16 (Debian 16.16-1.pgdg13+1)
-- Dumped by pg_dump version 16.16 (Debian 16.16-1.pgdg13+1)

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

DROP DATABASE IF EXISTS studentiunimi;
--
-- Name: studentiunimi; Type: DATABASE; Schema: -; Owner: -
--

CREATE DATABASE studentiunimi WITH TEMPLATE = template0 ENCODING = 'UTF8' LOCALE_PROVIDER = libc LOCALE = 'en_US.utf8';


\unrestrict 7tc8kSkNTkiAO7ejYwJ9W8oujVYO2PMgZV6ZhgrayMDIyFb1NXVgyGlxWDr0tuZ
\connect studentiunimi
\restrict 7tc8kSkNTkiAO7ejYwJ9W8oujVYO2PMgZV6ZhgrayMDIyFb1NXVgyGlxWDr0tuZ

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

SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- Name: auth_group; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.auth_group (
    id integer NOT NULL,
    name character varying(150) NOT NULL
);


--
-- Name: auth_group_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.auth_group_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: auth_group_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.auth_group_id_seq OWNED BY public.auth_group.id;


--
-- Name: auth_group_permissions; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.auth_group_permissions (
    id bigint NOT NULL,
    group_id integer NOT NULL,
    permission_id integer NOT NULL
);


--
-- Name: auth_group_permissions_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.auth_group_permissions_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: auth_group_permissions_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.auth_group_permissions_id_seq OWNED BY public.auth_group_permissions.id;


--
-- Name: auth_permission; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.auth_permission (
    id integer NOT NULL,
    name character varying(255) NOT NULL,
    content_type_id integer NOT NULL,
    codename character varying(100) NOT NULL
);


--
-- Name: auth_permission_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.auth_permission_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: auth_permission_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.auth_permission_id_seq OWNED BY public.auth_permission.id;


--
-- Name: auth_user; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.auth_user (
    id integer NOT NULL,
    password character varying(128) NOT NULL,
    last_login timestamp with time zone,
    is_superuser boolean NOT NULL,
    username character varying(150) NOT NULL,
    first_name character varying(150) NOT NULL,
    last_name character varying(150) NOT NULL,
    email character varying(254) NOT NULL,
    is_staff boolean NOT NULL,
    is_active boolean NOT NULL,
    date_joined timestamp with time zone NOT NULL
);


--
-- Name: auth_user_groups; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.auth_user_groups (
    id bigint NOT NULL,
    user_id integer NOT NULL,
    group_id integer NOT NULL
);


--
-- Name: auth_user_groups_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.auth_user_groups_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: auth_user_groups_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.auth_user_groups_id_seq OWNED BY public.auth_user_groups.id;


--
-- Name: auth_user_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.auth_user_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: auth_user_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.auth_user_id_seq OWNED BY public.auth_user.id;


--
-- Name: auth_user_user_permissions; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.auth_user_user_permissions (
    id bigint NOT NULL,
    user_id integer NOT NULL,
    permission_id integer NOT NULL
);


--
-- Name: auth_user_user_permissions_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.auth_user_user_permissions_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: auth_user_user_permissions_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.auth_user_user_permissions_id_seq OWNED BY public.auth_user_user_permissions.id;


--
-- Name: background_task; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.background_task (
    id bigint NOT NULL,
    task_name character varying(190) NOT NULL,
    task_params text NOT NULL,
    task_hash character varying(40) NOT NULL,
    verbose_name character varying(255),
    priority integer NOT NULL,
    run_at timestamp with time zone NOT NULL,
    repeat bigint NOT NULL,
    repeat_until timestamp with time zone,
    queue character varying(190),
    attempts integer NOT NULL,
    failed_at timestamp with time zone,
    last_error text NOT NULL,
    locked_by character varying(64),
    locked_at timestamp with time zone,
    creator_object_id integer,
    creator_content_type_id integer,
    CONSTRAINT background_task_creator_object_id_check CHECK ((creator_object_id >= 0))
);


--
-- Name: background_task_completedtask; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.background_task_completedtask (
    id bigint NOT NULL,
    task_name character varying(190) NOT NULL,
    task_params text NOT NULL,
    task_hash character varying(40) NOT NULL,
    verbose_name character varying(255),
    priority integer NOT NULL,
    run_at timestamp with time zone NOT NULL,
    repeat bigint NOT NULL,
    repeat_until timestamp with time zone,
    queue character varying(190),
    attempts integer NOT NULL,
    failed_at timestamp with time zone,
    last_error text NOT NULL,
    locked_by character varying(64),
    locked_at timestamp with time zone,
    creator_object_id integer,
    creator_content_type_id integer,
    CONSTRAINT background_task_completedtask_creator_object_id_check CHECK ((creator_object_id >= 0))
);


--
-- Name: background_task_completedtask_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.background_task_completedtask_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: background_task_completedtask_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.background_task_completedtask_id_seq OWNED BY public.background_task_completedtask.id;


--
-- Name: background_task_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.background_task_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: background_task_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.background_task_id_seq OWNED BY public.background_task.id;


--
-- Name: django_admin_log; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.django_admin_log (
    id integer NOT NULL,
    action_time timestamp with time zone NOT NULL,
    object_id text,
    object_repr character varying(200) NOT NULL,
    action_flag smallint NOT NULL,
    change_message text NOT NULL,
    content_type_id integer,
    user_id integer NOT NULL,
    CONSTRAINT django_admin_log_action_flag_check CHECK ((action_flag >= 0))
);


--
-- Name: django_admin_log_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.django_admin_log_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: django_admin_log_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.django_admin_log_id_seq OWNED BY public.django_admin_log.id;


--
-- Name: django_content_type; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.django_content_type (
    id integer NOT NULL,
    app_label character varying(100) NOT NULL,
    model character varying(100) NOT NULL
);


--
-- Name: django_content_type_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.django_content_type_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: django_content_type_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.django_content_type_id_seq OWNED BY public.django_content_type.id;


--
-- Name: django_migrations; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.django_migrations (
    id bigint NOT NULL,
    app character varying(255) NOT NULL,
    name character varying(255) NOT NULL,
    applied timestamp with time zone NOT NULL
);


--
-- Name: django_migrations_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.django_migrations_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: django_migrations_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.django_migrations_id_seq OWNED BY public.django_migrations.id;


--
-- Name: django_session; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.django_session (
    session_key character varying(40) NOT NULL,
    session_data text NOT NULL,
    expire_date timestamp with time zone NOT NULL
);


--
-- Name: roles_administrator; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.roles_administrator (
    baserole_ptr_id bigint NOT NULL
);


--
-- Name: roles_baserole; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.roles_baserole (
    id bigint NOT NULL,
    all_groups boolean NOT NULL,
    moderation_info boolean,
    moderation_del boolean,
    moderation_warn boolean,
    moderation_kick boolean,
    moderation_ban boolean,
    moderation_mute boolean,
    moderation_free boolean,
    moderation_superban boolean,
    moderation_superfree boolean,
    can_change_info boolean,
    can_invite_users boolean,
    can_pin_messages boolean,
    can_manage_chat boolean,
    can_delete_messages boolean,
    can_manage_voice_chats boolean,
    can_restrict_members boolean,
    can_promote_members boolean,
    django_user_id integer,
    polymorphic_ctype_id integer,
    tg_user_id bigint NOT NULL,
    extra_groups boolean NOT NULL,
    custom_title_override character varying(16),
    moderation_revoke_invite boolean
);


--
-- Name: roles_baserole_degrees; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.roles_baserole_degrees (
    id bigint NOT NULL,
    baserole_id bigint NOT NULL,
    degree_id bigint NOT NULL
);


--
-- Name: roles_baserole_degrees_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.roles_baserole_degrees_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: roles_baserole_degrees_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.roles_baserole_degrees_id_seq OWNED BY public.roles_baserole_degrees.id;


--
-- Name: roles_baserole_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.roles_baserole_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: roles_baserole_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.roles_baserole_id_seq OWNED BY public.roles_baserole.id;


--
-- Name: roles_moderator; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.roles_moderator (
    baserole_ptr_id bigint NOT NULL
);


--
-- Name: roles_professor; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.roles_professor (
    baserole_ptr_id bigint NOT NULL
);


--
-- Name: roles_representative; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.roles_representative (
    baserole_ptr_id bigint NOT NULL,
    political_list character varying(16) NOT NULL,
    political_role character varying(16) NOT NULL
);


--
-- Name: roles_superadministrator; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.roles_superadministrator (
    baserole_ptr_id bigint NOT NULL
);


--
-- Name: telegrambot_groupmembership; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.telegrambot_groupmembership (
    id bigint NOT NULL,
    group_id bigint NOT NULL,
    user_id bigint NOT NULL,
    last_seen timestamp with time zone NOT NULL,
    messages_count integer NOT NULL,
    status character varying(16) NOT NULL,
    CONSTRAINT telegram_groupmembership_messages_count_check CHECK ((messages_count >= 0))
);


--
-- Name: telegram_groupmembership_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.telegram_groupmembership_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: telegram_groupmembership_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.telegram_groupmembership_id_seq OWNED BY public.telegrambot_groupmembership.id;


--
-- Name: telegrambot_blacklisteduser; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.telegrambot_blacklisteduser (
    user_id bigint NOT NULL,
    source character varying(2) NOT NULL,
    CONSTRAINT telegrambot_blacklisteduser_user_id_check CHECK ((user_id >= 0))
);


--
-- Name: telegrambot_botwhitelist; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.telegrambot_botwhitelist (
    id bigint NOT NULL,
    username character varying(64) NOT NULL,
    whitelisted_by_id bigint
);


--
-- Name: telegrambot_botwhitelist_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.telegrambot_botwhitelist_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: telegrambot_botwhitelist_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.telegrambot_botwhitelist_id_seq OWNED BY public.telegrambot_botwhitelist.id;


--
-- Name: telegrambot_group; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.telegrambot_group (
    id bigint NOT NULL,
    title character varying(512) NOT NULL,
    description text,
    profile_picture character varying(100),
    invite_link character varying(128),
    owner_id bigint,
    bot_id integer,
    welcome_model text,
    ignore_admin_tagging boolean NOT NULL,
    language character varying(3),
    welcome_model_en text,
    welcome_model_it text
);


--
-- Name: telegrambot_messagefilter; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.telegrambot_messagefilter (
    id bigint NOT NULL,
    text text NOT NULL,
    match_type integer NOT NULL,
    notify boolean NOT NULL,
    delete boolean NOT NULL,
    mute boolean NOT NULL,
    ban boolean NOT NULL,
    superban boolean NOT NULL
);


--
-- Name: telegrambot_messagefilter_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

ALTER TABLE public.telegrambot_messagefilter ALTER COLUMN id ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME public.telegrambot_messagefilter_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: telegrambot_telegrambot; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.telegrambot_telegrambot (
    token character varying(64) NOT NULL,
    notes text,
    username character varying(32) NOT NULL,
    id integer NOT NULL
);


--
-- Name: telegrambot_telegrambot_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.telegrambot_telegrambot_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: telegrambot_telegrambot_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.telegrambot_telegrambot_id_seq OWNED BY public.telegrambot_telegrambot.id;


--
-- Name: telegrambot_telegramlog; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.telegrambot_telegramlog (
    id bigint NOT NULL,
    event integer NOT NULL,
    reason text,
    message text,
    "timestamp" timestamp with time zone NOT NULL,
    chat_id bigint,
    issuer_id bigint,
    target_id bigint,
    message_deleted boolean
);


--
-- Name: telegrambot_telegramlog_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.telegrambot_telegramlog_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: telegrambot_telegramlog_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.telegrambot_telegramlog_id_seq OWNED BY public.telegrambot_telegramlog.id;


--
-- Name: telegrambot_telegramuserbot; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.telegrambot_telegramuserbot (
    user_id bigint NOT NULL,
    active boolean NOT NULL,
    group_count integer NOT NULL,
    last_used timestamp with time zone NOT NULL,
    session_file character varying(100) NOT NULL
);


--
-- Name: telegrambot_user; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.telegrambot_user (
    id bigint NOT NULL,
    first_name character varying(256) NOT NULL,
    last_name character varying(256),
    reputation integer NOT NULL,
    warn_count integer NOT NULL,
    banned boolean NOT NULL,
    permissions_level integer NOT NULL,
    last_seen timestamp with time zone NOT NULL,
    username character varying(64),
    language character varying(3),
    CONSTRAINT telegram_user_id_check CHECK ((id >= 0))
);


--
-- Name: telegrambot_userprivilege; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.telegrambot_userprivilege (
    id bigint NOT NULL,
    type character varying(2) NOT NULL,
    scope character varying(2) NOT NULL,
    custom_title character varying(16),
    can_change_info boolean NOT NULL,
    can_invite_users boolean NOT NULL,
    can_pin_messages boolean NOT NULL,
    can_manage_chat boolean NOT NULL,
    can_delete_messages boolean NOT NULL,
    can_manage_voice_chats boolean NOT NULL,
    can_restrict_members boolean NOT NULL,
    can_promote_members boolean NOT NULL,
    user_id bigint NOT NULL,
    can_superban_members boolean NOT NULL
);


--
-- Name: telegrambot_userprivilege_authorized_degrees; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.telegrambot_userprivilege_authorized_degrees (
    id bigint NOT NULL,
    userprivilege_id bigint NOT NULL,
    degree_id bigint NOT NULL
);


--
-- Name: telegrambot_userprivilege_authorized_degrees_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.telegrambot_userprivilege_authorized_degrees_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: telegrambot_userprivilege_authorized_degrees_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.telegrambot_userprivilege_authorized_degrees_id_seq OWNED BY public.telegrambot_userprivilege_authorized_degrees.id;


--
-- Name: telegrambot_userprivilege_authorized_departments; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.telegrambot_userprivilege_authorized_departments (
    id bigint NOT NULL,
    userprivilege_id bigint NOT NULL,
    department_id bigint NOT NULL
);


--
-- Name: telegrambot_userprivilege_authorized_departments_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.telegrambot_userprivilege_authorized_departments_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: telegrambot_userprivilege_authorized_departments_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.telegrambot_userprivilege_authorized_departments_id_seq OWNED BY public.telegrambot_userprivilege_authorized_departments.id;


--
-- Name: telegrambot_userprivilege_authorized_groups; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.telegrambot_userprivilege_authorized_groups (
    id bigint NOT NULL,
    userprivilege_id bigint NOT NULL,
    group_id bigint NOT NULL
);


--
-- Name: telegrambot_userprivilege_authorized_groups_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.telegrambot_userprivilege_authorized_groups_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: telegrambot_userprivilege_authorized_groups_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.telegrambot_userprivilege_authorized_groups_id_seq OWNED BY public.telegrambot_userprivilege_authorized_groups.id;


--
-- Name: telegrambot_userprivilege_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.telegrambot_userprivilege_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: telegrambot_userprivilege_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.telegrambot_userprivilege_id_seq OWNED BY public.telegrambot_userprivilege.id;


--
-- Name: university_course; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.university_course (
    id bigint NOT NULL,
    name character varying(128) NOT NULL,
    cfu smallint NOT NULL,
    wiki_link character varying(128),
    group_id bigint,
    slug_unimi character varying(200),
    professor_id bigint,
    CONSTRAINT university_course_cfu_check CHECK ((cfu >= 0))
);


--
-- Name: university_course_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.university_course_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: university_course_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.university_course_id_seq OWNED BY public.university_course.id;


--
-- Name: university_coursedegree; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.university_coursedegree (
    id bigint NOT NULL,
    year smallint NOT NULL,
    semester smallint NOT NULL,
    course_id bigint NOT NULL,
    degree_id bigint NOT NULL
);


--
-- Name: university_coursedegree_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.university_coursedegree_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: university_coursedegree_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.university_coursedegree_id_seq OWNED BY public.university_coursedegree.id;


--
-- Name: university_courselink; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.university_courselink (
    id bigint NOT NULL,
    name character varying(32) NOT NULL,
    url character varying(200) NOT NULL,
    course_id bigint NOT NULL
);


--
-- Name: university_courselink_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.university_courselink_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: university_courselink_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.university_courselink_id_seq OWNED BY public.university_courselink.id;


--
-- Name: university_degree; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.university_degree (
    id bigint NOT NULL,
    name character varying(128) NOT NULL,
    type character varying(1) NOT NULL,
    department_id bigint NOT NULL,
    slug character varying(64) NOT NULL,
    group_id bigint,
    icon character varying(64)
);


--
-- Name: university_degree_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.university_degree_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: university_degree_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.university_degree_id_seq OWNED BY public.university_degree.id;


--
-- Name: university_department; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.university_department (
    id bigint NOT NULL,
    name character varying(128) NOT NULL,
    icon character varying(64),
    slug character varying(64) NOT NULL
);


--
-- Name: university_department_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.university_department_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: university_department_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.university_department_id_seq OWNED BY public.university_department.id;


--
-- Name: university_featuredgroup; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.university_featuredgroup (
    id bigint NOT NULL,
    name character varying(150) NOT NULL,
    description character varying(150) NOT NULL,
    category character varying(2) NOT NULL,
    image_url character varying(200),
    external_url character varying(200),
    button_name character varying(16),
    group_id bigint,
    description_en character varying(150),
    description_it character varying(150),
    name_en character varying(150),
    name_it character varying(150),
    button_name_en character varying(16),
    button_name_it character varying(16),
    "order" integer NOT NULL,
    CONSTRAINT university_featuredgroup_order_check CHECK (("order" >= 0))
);


--
-- Name: university_featuredgroup_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.university_featuredgroup_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: university_featuredgroup_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.university_featuredgroup_id_seq OWNED BY public.university_featuredgroup.id;


--
-- Name: university_professor; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.university_professor (
    id bigint NOT NULL,
    first_name character varying(64) NOT NULL,
    last_name character varying(64) NOT NULL,
    url character varying(256)
);


--
-- Name: university_professor_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.university_professor_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: university_professor_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.university_professor_id_seq OWNED BY public.university_professor.id;


--
-- Name: university_representative; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.university_representative (
    id bigint NOT NULL,
    degree_name character varying(64) NOT NULL,
    department_id bigint NOT NULL,
    tguser_id bigint NOT NULL
);


--
-- Name: university_representative_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.university_representative_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: university_representative_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.university_representative_id_seq OWNED BY public.university_representative.id;


--
-- Name: auth_group id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.auth_group ALTER COLUMN id SET DEFAULT nextval('public.auth_group_id_seq'::regclass);


--
-- Name: auth_group_permissions id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.auth_group_permissions ALTER COLUMN id SET DEFAULT nextval('public.auth_group_permissions_id_seq'::regclass);


--
-- Name: auth_permission id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.auth_permission ALTER COLUMN id SET DEFAULT nextval('public.auth_permission_id_seq'::regclass);


--
-- Name: auth_user id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.auth_user ALTER COLUMN id SET DEFAULT nextval('public.auth_user_id_seq'::regclass);


--
-- Name: auth_user_groups id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.auth_user_groups ALTER COLUMN id SET DEFAULT nextval('public.auth_user_groups_id_seq'::regclass);


--
-- Name: auth_user_user_permissions id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.auth_user_user_permissions ALTER COLUMN id SET DEFAULT nextval('public.auth_user_user_permissions_id_seq'::regclass);


--
-- Name: background_task id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.background_task ALTER COLUMN id SET DEFAULT nextval('public.background_task_id_seq'::regclass);


--
-- Name: background_task_completedtask id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.background_task_completedtask ALTER COLUMN id SET DEFAULT nextval('public.background_task_completedtask_id_seq'::regclass);


--
-- Name: django_admin_log id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.django_admin_log ALTER COLUMN id SET DEFAULT nextval('public.django_admin_log_id_seq'::regclass);


--
-- Name: django_content_type id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.django_content_type ALTER COLUMN id SET DEFAULT nextval('public.django_content_type_id_seq'::regclass);


--
-- Name: django_migrations id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.django_migrations ALTER COLUMN id SET DEFAULT nextval('public.django_migrations_id_seq'::regclass);


--
-- Name: roles_baserole id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.roles_baserole ALTER COLUMN id SET DEFAULT nextval('public.roles_baserole_id_seq'::regclass);


--
-- Name: roles_baserole_degrees id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.roles_baserole_degrees ALTER COLUMN id SET DEFAULT nextval('public.roles_baserole_degrees_id_seq'::regclass);


--
-- Name: telegrambot_botwhitelist id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.telegrambot_botwhitelist ALTER COLUMN id SET DEFAULT nextval('public.telegrambot_botwhitelist_id_seq'::regclass);


--
-- Name: telegrambot_groupmembership id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.telegrambot_groupmembership ALTER COLUMN id SET DEFAULT nextval('public.telegram_groupmembership_id_seq'::regclass);


--
-- Name: telegrambot_telegrambot id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.telegrambot_telegrambot ALTER COLUMN id SET DEFAULT nextval('public.telegrambot_telegrambot_id_seq'::regclass);


--
-- Name: telegrambot_telegramlog id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.telegrambot_telegramlog ALTER COLUMN id SET DEFAULT nextval('public.telegrambot_telegramlog_id_seq'::regclass);


--
-- Name: telegrambot_userprivilege id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.telegrambot_userprivilege ALTER COLUMN id SET DEFAULT nextval('public.telegrambot_userprivilege_id_seq'::regclass);


--
-- Name: telegrambot_userprivilege_authorized_degrees id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.telegrambot_userprivilege_authorized_degrees ALTER COLUMN id SET DEFAULT nextval('public.telegrambot_userprivilege_authorized_degrees_id_seq'::regclass);


--
-- Name: telegrambot_userprivilege_authorized_departments id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.telegrambot_userprivilege_authorized_departments ALTER COLUMN id SET DEFAULT nextval('public.telegrambot_userprivilege_authorized_departments_id_seq'::regclass);


--
-- Name: telegrambot_userprivilege_authorized_groups id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.telegrambot_userprivilege_authorized_groups ALTER COLUMN id SET DEFAULT nextval('public.telegrambot_userprivilege_authorized_groups_id_seq'::regclass);


--
-- Name: university_course id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.university_course ALTER COLUMN id SET DEFAULT nextval('public.university_course_id_seq'::regclass);


--
-- Name: university_coursedegree id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.university_coursedegree ALTER COLUMN id SET DEFAULT nextval('public.university_coursedegree_id_seq'::regclass);


--
-- Name: university_courselink id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.university_courselink ALTER COLUMN id SET DEFAULT nextval('public.university_courselink_id_seq'::regclass);


--
-- Name: university_degree id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.university_degree ALTER COLUMN id SET DEFAULT nextval('public.university_degree_id_seq'::regclass);


--
-- Name: university_department id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.university_department ALTER COLUMN id SET DEFAULT nextval('public.university_department_id_seq'::regclass);


--
-- Name: university_featuredgroup id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.university_featuredgroup ALTER COLUMN id SET DEFAULT nextval('public.university_featuredgroup_id_seq'::regclass);


--
-- Name: university_professor id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.university_professor ALTER COLUMN id SET DEFAULT nextval('public.university_professor_id_seq'::regclass);


--
-- Name: university_representative id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.university_representative ALTER COLUMN id SET DEFAULT nextval('public.university_representative_id_seq'::regclass);


--
-- Name: auth_group auth_group_name_key; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.auth_group
    ADD CONSTRAINT auth_group_name_key UNIQUE (name);


--
-- Name: auth_group_permissions auth_group_permissions_group_id_permission_id_0cd325b0_uniq; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.auth_group_permissions
    ADD CONSTRAINT auth_group_permissions_group_id_permission_id_0cd325b0_uniq UNIQUE (group_id, permission_id);


--
-- Name: auth_group_permissions auth_group_permissions_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.auth_group_permissions
    ADD CONSTRAINT auth_group_permissions_pkey PRIMARY KEY (id);


--
-- Name: auth_group auth_group_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.auth_group
    ADD CONSTRAINT auth_group_pkey PRIMARY KEY (id);


--
-- Name: auth_permission auth_permission_content_type_id_codename_01ab375a_uniq; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.auth_permission
    ADD CONSTRAINT auth_permission_content_type_id_codename_01ab375a_uniq UNIQUE (content_type_id, codename);


--
-- Name: auth_permission auth_permission_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.auth_permission
    ADD CONSTRAINT auth_permission_pkey PRIMARY KEY (id);


--
-- Name: auth_user_groups auth_user_groups_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.auth_user_groups
    ADD CONSTRAINT auth_user_groups_pkey PRIMARY KEY (id);


--
-- Name: auth_user_groups auth_user_groups_user_id_group_id_94350c0c_uniq; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.auth_user_groups
    ADD CONSTRAINT auth_user_groups_user_id_group_id_94350c0c_uniq UNIQUE (user_id, group_id);


--
-- Name: auth_user auth_user_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.auth_user
    ADD CONSTRAINT auth_user_pkey PRIMARY KEY (id);


--
-- Name: auth_user_user_permissions auth_user_user_permissions_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.auth_user_user_permissions
    ADD CONSTRAINT auth_user_user_permissions_pkey PRIMARY KEY (id);


--
-- Name: auth_user_user_permissions auth_user_user_permissions_user_id_permission_id_14a6b632_uniq; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.auth_user_user_permissions
    ADD CONSTRAINT auth_user_user_permissions_user_id_permission_id_14a6b632_uniq UNIQUE (user_id, permission_id);


--
-- Name: auth_user auth_user_username_key; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.auth_user
    ADD CONSTRAINT auth_user_username_key UNIQUE (username);


--
-- Name: background_task_completedtask background_task_completedtask_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.background_task_completedtask
    ADD CONSTRAINT background_task_completedtask_pkey PRIMARY KEY (id);


--
-- Name: background_task background_task_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.background_task
    ADD CONSTRAINT background_task_pkey PRIMARY KEY (id);


--
-- Name: django_admin_log django_admin_log_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.django_admin_log
    ADD CONSTRAINT django_admin_log_pkey PRIMARY KEY (id);


--
-- Name: django_content_type django_content_type_app_label_model_76bd3d3b_uniq; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.django_content_type
    ADD CONSTRAINT django_content_type_app_label_model_76bd3d3b_uniq UNIQUE (app_label, model);


--
-- Name: django_content_type django_content_type_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.django_content_type
    ADD CONSTRAINT django_content_type_pkey PRIMARY KEY (id);


--
-- Name: django_migrations django_migrations_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.django_migrations
    ADD CONSTRAINT django_migrations_pkey PRIMARY KEY (id);


--
-- Name: django_session django_session_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.django_session
    ADD CONSTRAINT django_session_pkey PRIMARY KEY (session_key);


--
-- Name: roles_administrator roles_administrator_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.roles_administrator
    ADD CONSTRAINT roles_administrator_pkey PRIMARY KEY (baserole_ptr_id);


--
-- Name: roles_baserole_degrees roles_baserole_degrees_baserole_id_degree_id_7b25ccc2_uniq; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.roles_baserole_degrees
    ADD CONSTRAINT roles_baserole_degrees_baserole_id_degree_id_7b25ccc2_uniq UNIQUE (baserole_id, degree_id);


--
-- Name: roles_baserole_degrees roles_baserole_degrees_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.roles_baserole_degrees
    ADD CONSTRAINT roles_baserole_degrees_pkey PRIMARY KEY (id);


--
-- Name: roles_baserole roles_baserole_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.roles_baserole
    ADD CONSTRAINT roles_baserole_pkey PRIMARY KEY (id);


--
-- Name: roles_moderator roles_moderator_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.roles_moderator
    ADD CONSTRAINT roles_moderator_pkey PRIMARY KEY (baserole_ptr_id);


--
-- Name: roles_professor roles_professor_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.roles_professor
    ADD CONSTRAINT roles_professor_pkey PRIMARY KEY (baserole_ptr_id);


--
-- Name: roles_representative roles_representative_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.roles_representative
    ADD CONSTRAINT roles_representative_pkey PRIMARY KEY (baserole_ptr_id);


--
-- Name: roles_superadministrator roles_superadministrator_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.roles_superadministrator
    ADD CONSTRAINT roles_superadministrator_pkey PRIMARY KEY (baserole_ptr_id);


--
-- Name: telegrambot_group telegram_group_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.telegrambot_group
    ADD CONSTRAINT telegram_group_pkey PRIMARY KEY (id);


--
-- Name: telegrambot_groupmembership telegram_groupmembership_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.telegrambot_groupmembership
    ADD CONSTRAINT telegram_groupmembership_pkey PRIMARY KEY (id);


--
-- Name: telegrambot_user telegram_user_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.telegrambot_user
    ADD CONSTRAINT telegram_user_pkey PRIMARY KEY (id);


--
-- Name: telegrambot_blacklisteduser telegrambot_blacklisteduser_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.telegrambot_blacklisteduser
    ADD CONSTRAINT telegrambot_blacklisteduser_pkey PRIMARY KEY (user_id);


--
-- Name: telegrambot_botwhitelist telegrambot_botwhitelist_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.telegrambot_botwhitelist
    ADD CONSTRAINT telegrambot_botwhitelist_pkey PRIMARY KEY (id);


--
-- Name: telegrambot_botwhitelist telegrambot_botwhitelist_username_key; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.telegrambot_botwhitelist
    ADD CONSTRAINT telegrambot_botwhitelist_username_key UNIQUE (username);


--
-- Name: telegrambot_groupmembership telegrambot_groupmembership_user_id_group_id_dc979844_uniq; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.telegrambot_groupmembership
    ADD CONSTRAINT telegrambot_groupmembership_user_id_group_id_dc979844_uniq UNIQUE (user_id, group_id);


--
-- Name: telegrambot_messagefilter telegrambot_messagefilter_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.telegrambot_messagefilter
    ADD CONSTRAINT telegrambot_messagefilter_pkey PRIMARY KEY (id);


--
-- Name: telegrambot_messagefilter telegrambot_messagefilter_text_match_type_0b4813b4_uniq; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.telegrambot_messagefilter
    ADD CONSTRAINT telegrambot_messagefilter_text_match_type_0b4813b4_uniq UNIQUE (text, match_type);


--
-- Name: telegrambot_telegrambot telegrambot_telegrambot_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.telegrambot_telegrambot
    ADD CONSTRAINT telegrambot_telegrambot_pkey PRIMARY KEY (id);


--
-- Name: telegrambot_telegrambot telegrambot_telegrambot_token_8ab3980c_uniq; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.telegrambot_telegrambot
    ADD CONSTRAINT telegrambot_telegrambot_token_8ab3980c_uniq UNIQUE (token);


--
-- Name: telegrambot_telegramlog telegrambot_telegramlog_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.telegrambot_telegramlog
    ADD CONSTRAINT telegrambot_telegramlog_pkey PRIMARY KEY (id);


--
-- Name: telegrambot_telegramuserbot telegrambot_telegramuserbot_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.telegrambot_telegramuserbot
    ADD CONSTRAINT telegrambot_telegramuserbot_pkey PRIMARY KEY (user_id);


--
-- Name: telegrambot_userprivilege_authorized_degrees telegrambot_userprivileg_userprivilege_id_degree__2f9e6a8d_uniq; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.telegrambot_userprivilege_authorized_degrees
    ADD CONSTRAINT telegrambot_userprivileg_userprivilege_id_degree__2f9e6a8d_uniq UNIQUE (userprivilege_id, degree_id);


--
-- Name: telegrambot_userprivilege_authorized_departments telegrambot_userprivileg_userprivilege_id_departm_807159f4_uniq; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.telegrambot_userprivilege_authorized_departments
    ADD CONSTRAINT telegrambot_userprivileg_userprivilege_id_departm_807159f4_uniq UNIQUE (userprivilege_id, department_id);


--
-- Name: telegrambot_userprivilege_authorized_groups telegrambot_userprivileg_userprivilege_id_group_i_0e5a7b8b_uniq; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.telegrambot_userprivilege_authorized_groups
    ADD CONSTRAINT telegrambot_userprivileg_userprivilege_id_group_i_0e5a7b8b_uniq UNIQUE (userprivilege_id, group_id);


--
-- Name: telegrambot_userprivilege_authorized_degrees telegrambot_userprivilege_authorized_degrees_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.telegrambot_userprivilege_authorized_degrees
    ADD CONSTRAINT telegrambot_userprivilege_authorized_degrees_pkey PRIMARY KEY (id);


--
-- Name: telegrambot_userprivilege_authorized_departments telegrambot_userprivilege_authorized_departments_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.telegrambot_userprivilege_authorized_departments
    ADD CONSTRAINT telegrambot_userprivilege_authorized_departments_pkey PRIMARY KEY (id);


--
-- Name: telegrambot_userprivilege_authorized_groups telegrambot_userprivilege_authorized_groups_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.telegrambot_userprivilege_authorized_groups
    ADD CONSTRAINT telegrambot_userprivilege_authorized_groups_pkey PRIMARY KEY (id);


--
-- Name: telegrambot_userprivilege telegrambot_userprivilege_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.telegrambot_userprivilege
    ADD CONSTRAINT telegrambot_userprivilege_pkey PRIMARY KEY (id);


--
-- Name: university_course university_course_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.university_course
    ADD CONSTRAINT university_course_pkey PRIMARY KEY (id);


--
-- Name: university_course university_course_slug_unimi_key; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.university_course
    ADD CONSTRAINT university_course_slug_unimi_key UNIQUE (slug_unimi);


--
-- Name: university_coursedegree university_coursedegree_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.university_coursedegree
    ADD CONSTRAINT university_coursedegree_pkey PRIMARY KEY (id);


--
-- Name: university_courselink university_courselink_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.university_courselink
    ADD CONSTRAINT university_courselink_pkey PRIMARY KEY (id);


--
-- Name: university_degree university_degree_name_type_0eeea80a_uniq; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.university_degree
    ADD CONSTRAINT university_degree_name_type_0eeea80a_uniq UNIQUE (name, type);


--
-- Name: university_degree university_degree_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.university_degree
    ADD CONSTRAINT university_degree_pkey PRIMARY KEY (id);


--
-- Name: university_department university_department_name_fe1a9cdc_uniq; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.university_department
    ADD CONSTRAINT university_department_name_fe1a9cdc_uniq UNIQUE (name);


--
-- Name: university_department university_department_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.university_department
    ADD CONSTRAINT university_department_pkey PRIMARY KEY (id);


--
-- Name: university_department university_department_slug_key; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.university_department
    ADD CONSTRAINT university_department_slug_key UNIQUE (slug);


--
-- Name: university_featuredgroup university_featuredgroup_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.university_featuredgroup
    ADD CONSTRAINT university_featuredgroup_pkey PRIMARY KEY (id);


--
-- Name: university_professor university_professor_first_name_last_name_a1971de4_uniq; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.university_professor
    ADD CONSTRAINT university_professor_first_name_last_name_a1971de4_uniq UNIQUE (first_name, last_name);


--
-- Name: university_professor university_professor_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.university_professor
    ADD CONSTRAINT university_professor_pkey PRIMARY KEY (id);


--
-- Name: university_representative university_representative_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.university_representative
    ADD CONSTRAINT university_representative_pkey PRIMARY KEY (id);


--
-- Name: auth_group_name_a6ea08ec_like; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX auth_group_name_a6ea08ec_like ON public.auth_group USING btree (name varchar_pattern_ops);


--
-- Name: auth_group_permissions_group_id_b120cbf9; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX auth_group_permissions_group_id_b120cbf9 ON public.auth_group_permissions USING btree (group_id);


--
-- Name: auth_group_permissions_permission_id_84c5c92e; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX auth_group_permissions_permission_id_84c5c92e ON public.auth_group_permissions USING btree (permission_id);


--
-- Name: auth_permission_content_type_id_2f476e4b; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX auth_permission_content_type_id_2f476e4b ON public.auth_permission USING btree (content_type_id);


--
-- Name: auth_user_groups_group_id_97559544; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX auth_user_groups_group_id_97559544 ON public.auth_user_groups USING btree (group_id);


--
-- Name: auth_user_groups_user_id_6a12ed8b; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX auth_user_groups_user_id_6a12ed8b ON public.auth_user_groups USING btree (user_id);


--
-- Name: auth_user_user_permissions_permission_id_1fbb5f2c; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX auth_user_user_permissions_permission_id_1fbb5f2c ON public.auth_user_user_permissions USING btree (permission_id);


--
-- Name: auth_user_user_permissions_user_id_a95ead1b; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX auth_user_user_permissions_user_id_a95ead1b ON public.auth_user_user_permissions USING btree (user_id);


--
-- Name: auth_user_username_6821ab7c_like; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX auth_user_username_6821ab7c_like ON public.auth_user USING btree (username varchar_pattern_ops);


--
-- Name: background_task_attempts_a9ade23d; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX background_task_attempts_a9ade23d ON public.background_task USING btree (attempts);


--
-- Name: background_task_completedtask_attempts_772a6783; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX background_task_completedtask_attempts_772a6783 ON public.background_task_completedtask USING btree (attempts);


--
-- Name: background_task_completedtask_creator_content_type_id_21d6a741; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX background_task_completedtask_creator_content_type_id_21d6a741 ON public.background_task_completedtask USING btree (creator_content_type_id);


--
-- Name: background_task_completedtask_failed_at_3de56618; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX background_task_completedtask_failed_at_3de56618 ON public.background_task_completedtask USING btree (failed_at);


--
-- Name: background_task_completedtask_locked_at_29c62708; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX background_task_completedtask_locked_at_29c62708 ON public.background_task_completedtask USING btree (locked_at);


--
-- Name: background_task_completedtask_locked_by_edc8a213; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX background_task_completedtask_locked_by_edc8a213 ON public.background_task_completedtask USING btree (locked_by);


--
-- Name: background_task_completedtask_locked_by_edc8a213_like; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX background_task_completedtask_locked_by_edc8a213_like ON public.background_task_completedtask USING btree (locked_by varchar_pattern_ops);


--
-- Name: background_task_completedtask_priority_9080692e; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX background_task_completedtask_priority_9080692e ON public.background_task_completedtask USING btree (priority);


--
-- Name: background_task_completedtask_queue_61fb0415; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX background_task_completedtask_queue_61fb0415 ON public.background_task_completedtask USING btree (queue);


--
-- Name: background_task_completedtask_queue_61fb0415_like; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX background_task_completedtask_queue_61fb0415_like ON public.background_task_completedtask USING btree (queue varchar_pattern_ops);


--
-- Name: background_task_completedtask_run_at_77c80f34; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX background_task_completedtask_run_at_77c80f34 ON public.background_task_completedtask USING btree (run_at);


--
-- Name: background_task_completedtask_task_hash_91187576; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX background_task_completedtask_task_hash_91187576 ON public.background_task_completedtask USING btree (task_hash);


--
-- Name: background_task_completedtask_task_hash_91187576_like; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX background_task_completedtask_task_hash_91187576_like ON public.background_task_completedtask USING btree (task_hash varchar_pattern_ops);


--
-- Name: background_task_completedtask_task_name_388dabc2; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX background_task_completedtask_task_name_388dabc2 ON public.background_task_completedtask USING btree (task_name);


--
-- Name: background_task_completedtask_task_name_388dabc2_like; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX background_task_completedtask_task_name_388dabc2_like ON public.background_task_completedtask USING btree (task_name varchar_pattern_ops);


--
-- Name: background_task_creator_content_type_id_61cc9af3; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX background_task_creator_content_type_id_61cc9af3 ON public.background_task USING btree (creator_content_type_id);


--
-- Name: background_task_failed_at_b81bba14; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX background_task_failed_at_b81bba14 ON public.background_task USING btree (failed_at);


--
-- Name: background_task_locked_at_0fb0f225; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX background_task_locked_at_0fb0f225 ON public.background_task USING btree (locked_at);


--
-- Name: background_task_locked_by_db7779e3; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX background_task_locked_by_db7779e3 ON public.background_task USING btree (locked_by);


--
-- Name: background_task_locked_by_db7779e3_like; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX background_task_locked_by_db7779e3_like ON public.background_task USING btree (locked_by varchar_pattern_ops);


--
-- Name: background_task_priority_88bdbce9; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX background_task_priority_88bdbce9 ON public.background_task USING btree (priority);


--
-- Name: background_task_queue_1d5f3a40; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX background_task_queue_1d5f3a40 ON public.background_task USING btree (queue);


--
-- Name: background_task_queue_1d5f3a40_like; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX background_task_queue_1d5f3a40_like ON public.background_task USING btree (queue varchar_pattern_ops);


--
-- Name: background_task_run_at_7baca3aa; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX background_task_run_at_7baca3aa ON public.background_task USING btree (run_at);


--
-- Name: background_task_task_hash_d8f233bd; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX background_task_task_hash_d8f233bd ON public.background_task USING btree (task_hash);


--
-- Name: background_task_task_hash_d8f233bd_like; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX background_task_task_hash_d8f233bd_like ON public.background_task USING btree (task_hash varchar_pattern_ops);


--
-- Name: background_task_task_name_4562d56a; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX background_task_task_name_4562d56a ON public.background_task USING btree (task_name);


--
-- Name: background_task_task_name_4562d56a_like; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX background_task_task_name_4562d56a_like ON public.background_task USING btree (task_name varchar_pattern_ops);


--
-- Name: banned_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX banned_idx ON public.telegrambot_user USING btree (id, banned);


--
-- Name: django_admin_log_content_type_id_c4bce8eb; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX django_admin_log_content_type_id_c4bce8eb ON public.django_admin_log USING btree (content_type_id);


--
-- Name: django_admin_log_user_id_c564eba6; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX django_admin_log_user_id_c564eba6 ON public.django_admin_log USING btree (user_id);


--
-- Name: django_session_expire_date_a5c62663; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX django_session_expire_date_a5c62663 ON public.django_session USING btree (expire_date);


--
-- Name: django_session_session_key_c0390e0f_like; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX django_session_session_key_c0390e0f_like ON public.django_session USING btree (session_key varchar_pattern_ops);


--
-- Name: id_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX id_idx ON public.telegrambot_user USING btree (id);


--
-- Name: name_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX name_idx ON public.telegrambot_user USING btree (first_name, last_name);


--
-- Name: roles_baserole_degrees_baserole_id_0ab7d504; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX roles_baserole_degrees_baserole_id_0ab7d504 ON public.roles_baserole_degrees USING btree (baserole_id);


--
-- Name: roles_baserole_degrees_degree_id_4052d753; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX roles_baserole_degrees_degree_id_4052d753 ON public.roles_baserole_degrees USING btree (degree_id);


--
-- Name: roles_baserole_django_user_id_b34d8ee8; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX roles_baserole_django_user_id_b34d8ee8 ON public.roles_baserole USING btree (django_user_id);


--
-- Name: roles_baserole_polymorphic_ctype_id_bee06897; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX roles_baserole_polymorphic_ctype_id_bee06897 ON public.roles_baserole USING btree (polymorphic_ctype_id);


--
-- Name: roles_baserole_tg_user_id_5b39a8e8; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX roles_baserole_tg_user_id_5b39a8e8 ON public.roles_baserole USING btree (tg_user_id);


--
-- Name: telegram_group_owner_id_95d17e28; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX telegram_group_owner_id_95d17e28 ON public.telegrambot_group USING btree (owner_id);


--
-- Name: telegram_groupmembership_group_id_f0f64bf9; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX telegram_groupmembership_group_id_f0f64bf9 ON public.telegrambot_groupmembership USING btree (group_id);


--
-- Name: telegram_groupmembership_user_id_925263ea; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX telegram_groupmembership_user_id_925263ea ON public.telegrambot_groupmembership USING btree (user_id);


--
-- Name: telegrambot_botwhitelist_username_eb0e11d9_like; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX telegrambot_botwhitelist_username_eb0e11d9_like ON public.telegrambot_botwhitelist USING btree (username varchar_pattern_ops);


--
-- Name: telegrambot_botwhitelist_whitelisted_by_id_ec520ac1; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX telegrambot_botwhitelist_whitelisted_by_id_ec520ac1 ON public.telegrambot_botwhitelist USING btree (whitelisted_by_id);


--
-- Name: telegrambot_group_bot_id_c74ddb4b; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX telegrambot_group_bot_id_c74ddb4b ON public.telegrambot_group USING btree (bot_id);


--
-- Name: telegrambot_telegrambot_token_8ab3980c_like; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX telegrambot_telegrambot_token_8ab3980c_like ON public.telegrambot_telegrambot USING btree (token varchar_pattern_ops);


--
-- Name: telegrambot_telegramlog_chat_id_a1bddd92; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX telegrambot_telegramlog_chat_id_a1bddd92 ON public.telegrambot_telegramlog USING btree (chat_id);


--
-- Name: telegrambot_telegramlog_issuer_id_60e996cf; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX telegrambot_telegramlog_issuer_id_60e996cf ON public.telegrambot_telegramlog USING btree (issuer_id);


--
-- Name: telegrambot_telegramlog_target_id_10c9bcc1; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX telegrambot_telegramlog_target_id_10c9bcc1 ON public.telegrambot_telegramlog USING btree (target_id);


--
-- Name: telegrambot_userprivilege__department_id_0cf9bed8; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX telegrambot_userprivilege__department_id_0cf9bed8 ON public.telegrambot_userprivilege_authorized_departments USING btree (department_id);


--
-- Name: telegrambot_userprivilege__userprivilege_id_3c8db366; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX telegrambot_userprivilege__userprivilege_id_3c8db366 ON public.telegrambot_userprivilege_authorized_departments USING btree (userprivilege_id);


--
-- Name: telegrambot_userprivilege__userprivilege_id_8ae73ca8; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX telegrambot_userprivilege__userprivilege_id_8ae73ca8 ON public.telegrambot_userprivilege_authorized_groups USING btree (userprivilege_id);


--
-- Name: telegrambot_userprivilege__userprivilege_id_fa7fb2ce; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX telegrambot_userprivilege__userprivilege_id_fa7fb2ce ON public.telegrambot_userprivilege_authorized_degrees USING btree (userprivilege_id);


--
-- Name: telegrambot_userprivilege_authorized_degrees_degree_id_de2c6041; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX telegrambot_userprivilege_authorized_degrees_degree_id_de2c6041 ON public.telegrambot_userprivilege_authorized_degrees USING btree (degree_id);


--
-- Name: telegrambot_userprivilege_authorized_groups_group_id_09249b8e; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX telegrambot_userprivilege_authorized_groups_group_id_09249b8e ON public.telegrambot_userprivilege_authorized_groups USING btree (group_id);


--
-- Name: telegrambot_userprivilege_user_id_09044f13; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX telegrambot_userprivilege_user_id_09044f13 ON public.telegrambot_userprivilege USING btree (user_id);


--
-- Name: university_course_group_id_373da10e; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX university_course_group_id_373da10e ON public.university_course USING btree (group_id);


--
-- Name: university_course_professor_id_fdda9d01; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX university_course_professor_id_fdda9d01 ON public.university_course USING btree (professor_id);


--
-- Name: university_course_slug_unimi_9f7cf959_like; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX university_course_slug_unimi_9f7cf959_like ON public.university_course USING btree (slug_unimi varchar_pattern_ops);


--
-- Name: university_coursedegree_course_id_213dd924; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX university_coursedegree_course_id_213dd924 ON public.university_coursedegree USING btree (course_id);


--
-- Name: university_coursedegree_degree_id_466a5ab3; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX university_coursedegree_degree_id_466a5ab3 ON public.university_coursedegree USING btree (degree_id);


--
-- Name: university_courselink_course_id_d8885ceb; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX university_courselink_course_id_d8885ceb ON public.university_courselink USING btree (course_id);


--
-- Name: university_degree_department_id_7d062c4a; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX university_degree_department_id_7d062c4a ON public.university_degree USING btree (department_id);


--
-- Name: university_degree_group_id_d014ea92; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX university_degree_group_id_d014ea92 ON public.university_degree USING btree (group_id);


--
-- Name: university_department_name_fe1a9cdc_like; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX university_department_name_fe1a9cdc_like ON public.university_department USING btree (name varchar_pattern_ops);


--
-- Name: university_department_slug_20e51437_like; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX university_department_slug_20e51437_like ON public.university_department USING btree (slug varchar_pattern_ops);


--
-- Name: university_featuredgroup_group_id_cb852dbf; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX university_featuredgroup_group_id_cb852dbf ON public.university_featuredgroup USING btree (group_id);


--
-- Name: university_representative_department_id_faf36b94; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX university_representative_department_id_faf36b94 ON public.university_representative USING btree (department_id);


--
-- Name: university_representative_tguser_id_07b25d3f; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX university_representative_tguser_id_07b25d3f ON public.university_representative USING btree (tguser_id);


--
-- Name: auth_group_permissions auth_group_permissio_permission_id_84c5c92e_fk_auth_perm; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.auth_group_permissions
    ADD CONSTRAINT auth_group_permissio_permission_id_84c5c92e_fk_auth_perm FOREIGN KEY (permission_id) REFERENCES public.auth_permission(id) DEFERRABLE INITIALLY DEFERRED;


--
-- Name: auth_group_permissions auth_group_permissions_group_id_b120cbf9_fk_auth_group_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.auth_group_permissions
    ADD CONSTRAINT auth_group_permissions_group_id_b120cbf9_fk_auth_group_id FOREIGN KEY (group_id) REFERENCES public.auth_group(id) DEFERRABLE INITIALLY DEFERRED;


--
-- Name: auth_permission auth_permission_content_type_id_2f476e4b_fk_django_co; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.auth_permission
    ADD CONSTRAINT auth_permission_content_type_id_2f476e4b_fk_django_co FOREIGN KEY (content_type_id) REFERENCES public.django_content_type(id) DEFERRABLE INITIALLY DEFERRED;


--
-- Name: auth_user_groups auth_user_groups_group_id_97559544_fk_auth_group_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.auth_user_groups
    ADD CONSTRAINT auth_user_groups_group_id_97559544_fk_auth_group_id FOREIGN KEY (group_id) REFERENCES public.auth_group(id) DEFERRABLE INITIALLY DEFERRED;


--
-- Name: auth_user_groups auth_user_groups_user_id_6a12ed8b_fk_auth_user_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.auth_user_groups
    ADD CONSTRAINT auth_user_groups_user_id_6a12ed8b_fk_auth_user_id FOREIGN KEY (user_id) REFERENCES public.auth_user(id) DEFERRABLE INITIALLY DEFERRED;


--
-- Name: auth_user_user_permissions auth_user_user_permi_permission_id_1fbb5f2c_fk_auth_perm; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.auth_user_user_permissions
    ADD CONSTRAINT auth_user_user_permi_permission_id_1fbb5f2c_fk_auth_perm FOREIGN KEY (permission_id) REFERENCES public.auth_permission(id) DEFERRABLE INITIALLY DEFERRED;


--
-- Name: auth_user_user_permissions auth_user_user_permissions_user_id_a95ead1b_fk_auth_user_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.auth_user_user_permissions
    ADD CONSTRAINT auth_user_user_permissions_user_id_a95ead1b_fk_auth_user_id FOREIGN KEY (user_id) REFERENCES public.auth_user(id) DEFERRABLE INITIALLY DEFERRED;


--
-- Name: background_task_completedtask background_task_comp_creator_content_type_21d6a741_fk_django_co; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.background_task_completedtask
    ADD CONSTRAINT background_task_comp_creator_content_type_21d6a741_fk_django_co FOREIGN KEY (creator_content_type_id) REFERENCES public.django_content_type(id) DEFERRABLE INITIALLY DEFERRED;


--
-- Name: background_task background_task_creator_content_type_61cc9af3_fk_django_co; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.background_task
    ADD CONSTRAINT background_task_creator_content_type_61cc9af3_fk_django_co FOREIGN KEY (creator_content_type_id) REFERENCES public.django_content_type(id) DEFERRABLE INITIALLY DEFERRED;


--
-- Name: django_admin_log django_admin_log_content_type_id_c4bce8eb_fk_django_co; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.django_admin_log
    ADD CONSTRAINT django_admin_log_content_type_id_c4bce8eb_fk_django_co FOREIGN KEY (content_type_id) REFERENCES public.django_content_type(id) DEFERRABLE INITIALLY DEFERRED;


--
-- Name: django_admin_log django_admin_log_user_id_c564eba6_fk_auth_user_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.django_admin_log
    ADD CONSTRAINT django_admin_log_user_id_c564eba6_fk_auth_user_id FOREIGN KEY (user_id) REFERENCES public.auth_user(id) DEFERRABLE INITIALLY DEFERRED;


--
-- Name: roles_administrator roles_administrator_baserole_ptr_id_27c9db98_fk_roles_bas; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.roles_administrator
    ADD CONSTRAINT roles_administrator_baserole_ptr_id_27c9db98_fk_roles_bas FOREIGN KEY (baserole_ptr_id) REFERENCES public.roles_baserole(id) DEFERRABLE INITIALLY DEFERRED;


--
-- Name: roles_baserole_degrees roles_baserole_degre_baserole_id_0ab7d504_fk_roles_bas; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.roles_baserole_degrees
    ADD CONSTRAINT roles_baserole_degre_baserole_id_0ab7d504_fk_roles_bas FOREIGN KEY (baserole_id) REFERENCES public.roles_baserole(id) DEFERRABLE INITIALLY DEFERRED;


--
-- Name: roles_baserole_degrees roles_baserole_degre_degree_id_4052d753_fk_universit; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.roles_baserole_degrees
    ADD CONSTRAINT roles_baserole_degre_degree_id_4052d753_fk_universit FOREIGN KEY (degree_id) REFERENCES public.university_degree(id) DEFERRABLE INITIALLY DEFERRED;


--
-- Name: roles_baserole roles_baserole_django_user_id_b34d8ee8_fk_auth_user_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.roles_baserole
    ADD CONSTRAINT roles_baserole_django_user_id_b34d8ee8_fk_auth_user_id FOREIGN KEY (django_user_id) REFERENCES public.auth_user(id) DEFERRABLE INITIALLY DEFERRED;


--
-- Name: roles_baserole roles_baserole_polymorphic_ctype_id_bee06897_fk_django_co; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.roles_baserole
    ADD CONSTRAINT roles_baserole_polymorphic_ctype_id_bee06897_fk_django_co FOREIGN KEY (polymorphic_ctype_id) REFERENCES public.django_content_type(id) DEFERRABLE INITIALLY DEFERRED;


--
-- Name: roles_baserole roles_baserole_tg_user_id_5b39a8e8_fk_telegrambot_user_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.roles_baserole
    ADD CONSTRAINT roles_baserole_tg_user_id_5b39a8e8_fk_telegrambot_user_id FOREIGN KEY (tg_user_id) REFERENCES public.telegrambot_user(id) DEFERRABLE INITIALLY DEFERRED;


--
-- Name: roles_moderator roles_moderator_baserole_ptr_id_d7855882_fk_roles_baserole_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.roles_moderator
    ADD CONSTRAINT roles_moderator_baserole_ptr_id_d7855882_fk_roles_baserole_id FOREIGN KEY (baserole_ptr_id) REFERENCES public.roles_baserole(id) DEFERRABLE INITIALLY DEFERRED;


--
-- Name: roles_professor roles_professor_baserole_ptr_id_8b8aec7f_fk_roles_baserole_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.roles_professor
    ADD CONSTRAINT roles_professor_baserole_ptr_id_8b8aec7f_fk_roles_baserole_id FOREIGN KEY (baserole_ptr_id) REFERENCES public.roles_baserole(id) DEFERRABLE INITIALLY DEFERRED;


--
-- Name: roles_representative roles_representative_baserole_ptr_id_af785457_fk_roles_bas; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.roles_representative
    ADD CONSTRAINT roles_representative_baserole_ptr_id_af785457_fk_roles_bas FOREIGN KEY (baserole_ptr_id) REFERENCES public.roles_baserole(id) DEFERRABLE INITIALLY DEFERRED;


--
-- Name: roles_superadministrator roles_superadministr_baserole_ptr_id_6910a4f8_fk_roles_bas; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.roles_superadministrator
    ADD CONSTRAINT roles_superadministr_baserole_ptr_id_6910a4f8_fk_roles_bas FOREIGN KEY (baserole_ptr_id) REFERENCES public.roles_baserole(id) DEFERRABLE INITIALLY DEFERRED;


--
-- Name: telegrambot_group telegram_group_owner_id_95d17e28_fk_telegram_user_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.telegrambot_group
    ADD CONSTRAINT telegram_group_owner_id_95d17e28_fk_telegram_user_id FOREIGN KEY (owner_id) REFERENCES public.telegrambot_user(id) DEFERRABLE INITIALLY DEFERRED;


--
-- Name: telegrambot_groupmembership telegram_groupmembership_group_id_f0f64bf9_fk_telegram_group_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.telegrambot_groupmembership
    ADD CONSTRAINT telegram_groupmembership_group_id_f0f64bf9_fk_telegram_group_id FOREIGN KEY (group_id) REFERENCES public.telegrambot_group(id) DEFERRABLE INITIALLY DEFERRED;


--
-- Name: telegrambot_groupmembership telegram_groupmembership_user_id_925263ea_fk_telegram_user_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.telegrambot_groupmembership
    ADD CONSTRAINT telegram_groupmembership_user_id_925263ea_fk_telegram_user_id FOREIGN KEY (user_id) REFERENCES public.telegrambot_user(id) DEFERRABLE INITIALLY DEFERRED;


--
-- Name: telegrambot_botwhitelist telegrambot_botwhite_whitelisted_by_id_ec520ac1_fk_telegramb; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.telegrambot_botwhitelist
    ADD CONSTRAINT telegrambot_botwhite_whitelisted_by_id_ec520ac1_fk_telegramb FOREIGN KEY (whitelisted_by_id) REFERENCES public.telegrambot_user(id) DEFERRABLE INITIALLY DEFERRED;


--
-- Name: telegrambot_group telegrambot_group_bot_id_c74ddb4b_fk_telegramb; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.telegrambot_group
    ADD CONSTRAINT telegrambot_group_bot_id_c74ddb4b_fk_telegramb FOREIGN KEY (bot_id) REFERENCES public.telegrambot_telegrambot(id) DEFERRABLE INITIALLY DEFERRED;


--
-- Name: telegrambot_telegramlog telegrambot_telegram_chat_id_a1bddd92_fk_telegramb; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.telegrambot_telegramlog
    ADD CONSTRAINT telegrambot_telegram_chat_id_a1bddd92_fk_telegramb FOREIGN KEY (chat_id) REFERENCES public.telegrambot_group(id) DEFERRABLE INITIALLY DEFERRED;


--
-- Name: telegrambot_telegramlog telegrambot_telegram_issuer_id_60e996cf_fk_telegramb; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.telegrambot_telegramlog
    ADD CONSTRAINT telegrambot_telegram_issuer_id_60e996cf_fk_telegramb FOREIGN KEY (issuer_id) REFERENCES public.telegrambot_user(id) DEFERRABLE INITIALLY DEFERRED;


--
-- Name: telegrambot_telegramlog telegrambot_telegram_target_id_10c9bcc1_fk_telegramb; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.telegrambot_telegramlog
    ADD CONSTRAINT telegrambot_telegram_target_id_10c9bcc1_fk_telegramb FOREIGN KEY (target_id) REFERENCES public.telegrambot_user(id) DEFERRABLE INITIALLY DEFERRED;


--
-- Name: telegrambot_telegramuserbot telegrambot_telegram_user_id_3c144785_fk_telegramb; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.telegrambot_telegramuserbot
    ADD CONSTRAINT telegrambot_telegram_user_id_3c144785_fk_telegramb FOREIGN KEY (user_id) REFERENCES public.telegrambot_user(id) DEFERRABLE INITIALLY DEFERRED;


--
-- Name: telegrambot_userprivilege_authorized_degrees telegrambot_userpriv_degree_id_de2c6041_fk_universit; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.telegrambot_userprivilege_authorized_degrees
    ADD CONSTRAINT telegrambot_userpriv_degree_id_de2c6041_fk_universit FOREIGN KEY (degree_id) REFERENCES public.university_degree(id) DEFERRABLE INITIALLY DEFERRED;


--
-- Name: telegrambot_userprivilege_authorized_departments telegrambot_userpriv_department_id_0cf9bed8_fk_universit; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.telegrambot_userprivilege_authorized_departments
    ADD CONSTRAINT telegrambot_userpriv_department_id_0cf9bed8_fk_universit FOREIGN KEY (department_id) REFERENCES public.university_department(id) DEFERRABLE INITIALLY DEFERRED;


--
-- Name: telegrambot_userprivilege_authorized_groups telegrambot_userpriv_group_id_09249b8e_fk_telegramb; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.telegrambot_userprivilege_authorized_groups
    ADD CONSTRAINT telegrambot_userpriv_group_id_09249b8e_fk_telegramb FOREIGN KEY (group_id) REFERENCES public.telegrambot_group(id) DEFERRABLE INITIALLY DEFERRED;


--
-- Name: telegrambot_userprivilege telegrambot_userpriv_user_id_09044f13_fk_telegramb; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.telegrambot_userprivilege
    ADD CONSTRAINT telegrambot_userpriv_user_id_09044f13_fk_telegramb FOREIGN KEY (user_id) REFERENCES public.telegrambot_user(id) DEFERRABLE INITIALLY DEFERRED;


--
-- Name: telegrambot_userprivilege_authorized_departments telegrambot_userpriv_userprivilege_id_3c8db366_fk_telegramb; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.telegrambot_userprivilege_authorized_departments
    ADD CONSTRAINT telegrambot_userpriv_userprivilege_id_3c8db366_fk_telegramb FOREIGN KEY (userprivilege_id) REFERENCES public.telegrambot_userprivilege(id) DEFERRABLE INITIALLY DEFERRED;


--
-- Name: telegrambot_userprivilege_authorized_groups telegrambot_userpriv_userprivilege_id_8ae73ca8_fk_telegramb; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.telegrambot_userprivilege_authorized_groups
    ADD CONSTRAINT telegrambot_userpriv_userprivilege_id_8ae73ca8_fk_telegramb FOREIGN KEY (userprivilege_id) REFERENCES public.telegrambot_userprivilege(id) DEFERRABLE INITIALLY DEFERRED;


--
-- Name: telegrambot_userprivilege_authorized_degrees telegrambot_userpriv_userprivilege_id_fa7fb2ce_fk_telegramb; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.telegrambot_userprivilege_authorized_degrees
    ADD CONSTRAINT telegrambot_userpriv_userprivilege_id_fa7fb2ce_fk_telegramb FOREIGN KEY (userprivilege_id) REFERENCES public.telegrambot_userprivilege(id) DEFERRABLE INITIALLY DEFERRED;


--
-- Name: university_course university_course_group_id_373da10e_fk_telegram_group_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.university_course
    ADD CONSTRAINT university_course_group_id_373da10e_fk_telegram_group_id FOREIGN KEY (group_id) REFERENCES public.telegrambot_group(id) DEFERRABLE INITIALLY DEFERRED;


--
-- Name: university_course university_course_professor_id_fdda9d01_fk_universit; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.university_course
    ADD CONSTRAINT university_course_professor_id_fdda9d01_fk_universit FOREIGN KEY (professor_id) REFERENCES public.university_professor(id) DEFERRABLE INITIALLY DEFERRED;


--
-- Name: university_coursedegree university_coursedeg_course_id_213dd924_fk_universit; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.university_coursedegree
    ADD CONSTRAINT university_coursedeg_course_id_213dd924_fk_universit FOREIGN KEY (course_id) REFERENCES public.university_course(id) DEFERRABLE INITIALLY DEFERRED;


--
-- Name: university_coursedegree university_coursedeg_degree_id_466a5ab3_fk_universit; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.university_coursedegree
    ADD CONSTRAINT university_coursedeg_degree_id_466a5ab3_fk_universit FOREIGN KEY (degree_id) REFERENCES public.university_degree(id) DEFERRABLE INITIALLY DEFERRED;


--
-- Name: university_courselink university_courselin_course_id_d8885ceb_fk_universit; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.university_courselink
    ADD CONSTRAINT university_courselin_course_id_d8885ceb_fk_universit FOREIGN KEY (course_id) REFERENCES public.university_course(id) DEFERRABLE INITIALLY DEFERRED;


--
-- Name: university_degree university_degree_department_id_7d062c4a_fk_universit; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.university_degree
    ADD CONSTRAINT university_degree_department_id_7d062c4a_fk_universit FOREIGN KEY (department_id) REFERENCES public.university_department(id) DEFERRABLE INITIALLY DEFERRED;


--
-- Name: university_degree university_degree_group_id_d014ea92_fk_telegrambot_group_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.university_degree
    ADD CONSTRAINT university_degree_group_id_d014ea92_fk_telegrambot_group_id FOREIGN KEY (group_id) REFERENCES public.telegrambot_group(id) DEFERRABLE INITIALLY DEFERRED;


--
-- Name: university_featuredgroup university_featuredg_group_id_cb852dbf_fk_telegramb; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.university_featuredgroup
    ADD CONSTRAINT university_featuredg_group_id_cb852dbf_fk_telegramb FOREIGN KEY (group_id) REFERENCES public.telegrambot_group(id) DEFERRABLE INITIALLY DEFERRED;


--
-- Name: university_representative university_represent_department_id_faf36b94_fk_universit; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.university_representative
    ADD CONSTRAINT university_represent_department_id_faf36b94_fk_universit FOREIGN KEY (department_id) REFERENCES public.university_department(id) DEFERRABLE INITIALLY DEFERRED;


--
-- Name: university_representative university_represent_tguser_id_07b25d3f_fk_telegram_; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.university_representative
    ADD CONSTRAINT university_represent_tguser_id_07b25d3f_fk_telegram_ FOREIGN KEY (tguser_id) REFERENCES public.telegrambot_user(id) DEFERRABLE INITIALLY DEFERRED;


--
-- PostgreSQL database dump complete
--

\unrestrict 7tc8kSkNTkiAO7ejYwJ9W8oujVYO2PMgZV6ZhgrayMDIyFb1NXVgyGlxWDr0tuZ

