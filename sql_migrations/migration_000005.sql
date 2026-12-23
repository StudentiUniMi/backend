-- Remove unnecessary tables and remove roles namespace.
-- Roles will probably be extracted into their own table in the future or not,
-- being able to set permissions on a per-user basis has proven useful in the
-- past.

create type roles as enum ('superadministrator', 'administrator', 'moderator', 'professor', 'representative');
alter table public.roles_baserole add column role roles;

update public.roles_baserole rb
	set role = 'superadministrator'
	where (
		select true from public.roles_superadministrator rs
		where rs.baserole_ptr_id = rb.id
	)
;

update public.roles_baserole rb
	set role = 'administrator'
	where (
		select true from public.roles_administrator ra
		where ra.baserole_ptr_id = rb.id
	)
;

update public.roles_baserole rb
	set role = 'moderator'
	where (
		select true from public.roles_moderator rm
		where rm.baserole_ptr_id = rb.id
	)
;

update public.roles_baserole rb
	set role = 'professor'
	where (
		select true from public.roles_professor rp
		where rp.baserole_ptr_id = rb.id
	)
;

update public.roles_baserole rb
	set role = 'representative'
	where (
		select true from public.roles_representative rr
		where rr.baserole_ptr_id = rb.id
	)
;

drop table public.roles_superadministrator;
drop table public.roles_administrator;
drop table public.roles_moderator;
drop table public.roles_professor;
drop table public.roles_representative;

alter table public.roles_baserole rename to privilages;
alter table public.roles_baserole_degrees rename to privilages_degrees;