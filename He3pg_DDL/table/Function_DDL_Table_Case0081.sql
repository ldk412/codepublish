
-- @testpoint: 创建带唯一约束的表(表级)，违背约束时合理报错
-- @owner: jikang
DROP TABLE IF EXISTS tab_12;
CREATE TABLE tab_12
(id                      numeric(7)UNIQUE,
 use_filename              VARCHAR(20),
 filename                  VARCHAR(255),
 text                       VARCHAR(2000),
 UNIQUE(id)
  );
insert into tab_12 values(1,'李','小龙','截拳道大师');
insert into tab_12 values(1,'李','小龙','截拳道大师');
select * from  tab_12;
drop table if exists tab_12;
