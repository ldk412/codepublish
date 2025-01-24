
-- @testpoint: 创建带 NOT NULL 约束的行存表字段约束，插入数据为空时合理报错
-- @owner: jikang
DROP TABLE IF EXISTS tab_12;
CREATE TABLE tab_12
(id                     numeric(7) not null,
 use_filename              VARCHAR(20),
 filename                  VARCHAR(255),
 text                       VARCHAR(2000)
 );
insert into tab_12 values(1,'李','小龙','截拳道大师');
insert into tab_12 values(2,'zhang','小gou','空手道道大师');

--ERROR:  null value in column "id" violates not-null constraint
insert into tab_12 (use_filename,filename,text)values('wan123','xiaoxiao','跆拳道大师');
select * from  tab_12;
DROP TABLE IF EXISTS tab_12;
