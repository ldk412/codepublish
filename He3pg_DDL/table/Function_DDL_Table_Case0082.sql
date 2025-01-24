
-- @testpoint: 创建带非空约束的表(列级)，在插入数据为空时合理报错
-- @owner: jikang

DROP TABLE IF EXISTS tab_12;
CREATE TABLE tab_12
(id                      numeric(7)not null,
 use_filename              VARCHAR(20),
 filename                  VARCHAR(255),
 text                       VARCHAR(2000));
insert into tab_12 values(1,'李','小龙','截拳道大师');
insert into tab_12 (use_filename,filename,text)values('李','小龙','截拳道大师');
select * from  tab_12;
drop table if exists tab_12;
