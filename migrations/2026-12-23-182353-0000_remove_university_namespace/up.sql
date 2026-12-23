-- Remove university namespace

alter table public.university_course rename to course;
alter table public.university_coursedegree rename to course_degree;
alter table public.university_courselink rename to courselink;
alter table public.university_degree rename to degree;
alter table public.university_department rename to department;
alter table public.university_featuredgroup rename to featured_group;
alter table public.university_professor rename to professor;
alter table public.university_representative rename to representative;