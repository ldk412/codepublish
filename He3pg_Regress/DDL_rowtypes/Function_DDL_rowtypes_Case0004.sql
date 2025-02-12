-- @testpoint: Regress, Function, DDL_rowtypes
-- @owner:jiamin
--检查资源
drop type if exists quad;
drop type if exists complex;
-- 创建复合类型 complex，成功
create type complex as (r float8, i float8);
-- 创建嵌套复合类型 quad，成功
create type quad as (c1 complex, c2 complex);


-- 测试 I/O 转换和行构造，成功
select (1.1,2.2)::complex, row((3.3,4.4),(5.5,null))::quad;

-- 清理资源
drop type  quad;
drop type  complex;