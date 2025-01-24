
-- @testpoint: 创建带 DEFAULT常量值约束的行存表字段约束
-- @owner: jikang
DROP TABLE IF EXISTS tab_12;
CREATE TABLE tab_12
(id                     numeric(7) ,
 use_filename              VARCHAR(20),
 filename                  VARCHAR(255),
 text                       VARCHAR(2000) DEFAULT 'qwer'
 );
insert into tab_12 values(1,'李','小龙','截拳道大师');
insert into tab_12 values(2,'zhang','小gou','空手道道大师');
insert into tab_12 (id,use_filename,filename)values(23,'wan123','xiaoxiao');
select * from  tab_12;

DROP TABLE IF EXISTS tab_12;
