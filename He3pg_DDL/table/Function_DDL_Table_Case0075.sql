
-- @testpoint: 创建一个有复合主键约束的表
-- @owner: jikang

DROP TABLE IF EXISTS tab_18;
CREATE TABLE IF not EXISTS tab_18
(id                      numeric(7) ,
 name              VARCHAR(20) ,
 filename                  VARCHAR(255),
 text                       VARCHAR(2000),
 PRIMARY KEY(id,name)
 );
insert into tab_18 values(1,'李','小龙','截拳道大师');
select * from tab_18;
DROP TABLE IF EXISTS tab_18;
