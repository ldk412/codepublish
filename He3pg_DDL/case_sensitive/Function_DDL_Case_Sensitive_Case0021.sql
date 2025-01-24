
--  @testpoint: --alter验证字段大小写敏感
-- @owner: yuchen

drop table if EXISTS false_1 CASCADE;
create table false_1(A int,b CHAR(10));

--expect:成功
alter table false_1
    ALTER COLUMN  B TYPE varchar;
alter table false_1
    ALTER COLUMN b TYPE text;

SELECT col_description(a.attrelid,a.attnum) as comment,format_type(a.atttypid,a.atttypmod) as type,a.attname as name, a.attnotnull as notnull
FROM pg_class as c,pg_attribute as a
where c.relname = 'false_1' and a.attrelid = c.oid and a.attnum>0;

drop table if EXISTS false_1 CASCADE;
