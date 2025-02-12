-- @testpoint: Regress, Function, DDL_rowtypes
-- @owner:jiamin
--检查资源
drop table if exists people;
drop table if exists fullname;
-- 创建临时表 fullname，成功
create temp table fullname (first text, last text);
-- 创建临时表 people，成功
create temp table people (fn fullname, bd date);
-- 向 people 表中插入数据，成功
insert into people values ('(Joe,Blow)', '1984-01-10');


-- 查询 people 表中的数据，检查修改后的结果，成功
select * from people;

-- 清理资源
drop table  people;
drop table  fullname;
