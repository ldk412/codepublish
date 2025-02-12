-- @owner: yuchen
-- @testpoint: 比较操作符>=，字符类型

-- 字符类型,比较的是ascii码值
select 'abc'::char(5) >= 'stude'::char(5);
select 'student'::char(5) >= 'stu'::char(5);
select 'student'::char(5) >= 'student'::nchar(5);
select 'student'::char(5) >= 'stu'::CHARACTER(5);
select 'student'::VARCHAR(5) >= 'student'::VARCHAR(5);
select 'students'::CHARACTER VARYING(5) >= 'student'::CHARACTER VARYING(5);
select 'students'::varchar(5) >= 'student'::varchar(5);
select 'students'::text >= 'student'::text;