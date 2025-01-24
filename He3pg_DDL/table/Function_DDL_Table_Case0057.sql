
-- @testpoint: create table和LIKE INCLUDING CONSTRAINTS参数结合使用,插入数据违背check时合理报错
-- @owner: jikang

DROP TABLE IF EXISTS tab_12;
drop table if exists long;
CREATE TABLE tab_12
(id                     numeric(7)check(id>0),
 use_filename              VARCHAR(20) ,
 filename                  VARCHAR(255),
 text                       VARCHAR(2000)
 );
insert into tab_12 values(10,'zhang','gongfu','大师');
insert into tab_12 values(0,'zhang','gongfu','大师');
insert into tab_12 values(-10,'zhang','gongfu','大师');
select * from tab_12;
create table long (like  tab_12 INCLUDING CONSTRAINTS);
insert into long values(0,'wanh','ni','大lao师');
select * from long;
drop table if exists tab_12;
drop table if exists long;
