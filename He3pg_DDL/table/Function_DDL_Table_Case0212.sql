-- @testpoint: create table时复制有约束和非空字段的表结构
-- @owner: jikang

DROP TABLE IF EXISTS s_longtext;
CREATE TABLE s_longtext
(id                      NUMERIC(7)
   CONSTRAINT s_longtext_id_nn NOT NULL,
 use_filename              VARCHAR(20),
 filename                  VARCHAR(255),
 text                       VARCHAR(2000)
  );
insert into s_longtext values(1,'李','小龙','截拳道大师');

drop table if exists lesli;
create table lesli as select text as text from s_longtext;
select * from lesli;
DROP TABLE IF EXISTS s_longtext;
drop table if exists lesli;
