-- @testpoint: Regress, Function, DDL_rowtypes
-- @owner:jiamin
--检查资源
drop table if exists pp;
drop table if exists people;
drop table if exists fullname;
-- 创建临时表 fullname，成功
create temp table fullname (first text, last text);
-- 创建临时表 people，成功
create temp table people (fn fullname, bd date);
-- 向 people 表中插入数据，成功
insert into people values ('(Joe,Blow)', '1984-01-10');

-- 测试 toasted 引用在复合值中的情况，成功
create temp table pp (f1 text);
insert into pp values (repeat('abcdefghijkl', 100000));


-- 清理资源
drop table pp;
drop table  people;
drop table  fullname;