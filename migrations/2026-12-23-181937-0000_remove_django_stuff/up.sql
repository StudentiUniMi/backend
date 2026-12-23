-- Remove Django specific tables

drop table public.auth_group_permissions;
drop table public.auth_user_groups;
drop table public.auth_group;

alter table public.roles_baserole drop column django_user_id;
drop table public.django_admin_log;
drop table public.auth_user_user_permissions;
drop table public.auth_user;

drop table public.background_task_completedtask;
drop table public.background_task;

drop table public.auth_permission;
alter table public.roles_baserole drop column polymorphic_ctype_id;

drop table public.django_content_type;

drop table public.django_migrations;

drop table public.django_session;
