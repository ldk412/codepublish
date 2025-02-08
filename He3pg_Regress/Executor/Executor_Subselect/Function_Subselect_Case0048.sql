-- @testpoint: Regress, Function, Subselect
-- @owner: zhangwenlin 
-- 测试 IN 使用 UniquePath 时的唯一性语义，成功
create temp table ta (id int primary key, val int);

insert into ta values(1,1```sql
);
insert into ta values(2,2);

create temp table tb (id int primary key, aval int);

insert into tb values(1,1);
insert into tb values(2,2);
insert into tb values(3,1);

-- 测试 IN 使用 UniquePath 时的唯一性语义，成功
SELECT * FROM ta WHERE id IN
    (SELECT aval FROM tb WHERE aval = 1);