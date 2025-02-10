-- @testpoint: Regress, Function, Domain
-- @owner: zhangtao 
-- 创建域
create domain domainvarchar varchar(5);
create domain domainnumeric numeric(8,2);
create domain domainint4 int4;
create domain domaintext text;

-- 测试显式强制转换（成功）
SELECT cast('123456' as domainvarchar);
SELECT cast('12345' as domainvarchar);

-- 创建表
create table basictest
           ( testint4 domainint4
           , testtext domaintext
           , testvarchar domainvarchar
           , testnumeric domainnumeric
           );

-- 插入数据，成功
INSERT INTO basictest values ('88', 'haha', 'short', '123.12');


-- 插入数据，成功（numeric截断）
INSERT INTO basictest values ('88', 'haha', 'short', '123.1212');


