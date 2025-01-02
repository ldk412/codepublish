-- @owner: @songjing20
-- @date: 2022/7/4
-- @testpoint: 创建表，使用同义词数据类型

--step1:创建模式;expect:成功
drop schema if exists s_synonym_0077 cascade;
create schema s_synonym_0077;

--step2:创建不存在类型的同义词;expect:成功
create or replace synonym syn_synonym_0077 for s_synonym_0077.ty_type_0077;

--step3:创建类型,指定模式;expect:成功
create type s_synonym_0077.ty_type_0077 as (a int, b int);

--step4:创建表，使用同义词数据类型,;expect:成功
create table s_synonym_0077.t_synonym_0077(c1 int, c2 syn_synonym_0077);
create table t_synonym_0077(c1 int, c2 syn_synonym_0077);

--step5:查询表c2字段类型;expect:为创建的类型ty_type_0077
select relname, attname, typname from pg_type join pg_attribute on oid = atttypid join pg_class on attrelid = relfilenode
where relname = 't_synonym_0077' and attname = 'c2';

--step6:清理环境;expect:成功
drop table t_synonym_0077;
drop schema s_synonym_0077 cascade;
drop synonym syn_synonym_0077;