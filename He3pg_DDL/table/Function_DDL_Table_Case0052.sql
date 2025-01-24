
-- @testpoint: create 结合if not exists 使用
-- @owner: jikang
DROP TABLE IF EXISTS s_longtext;
CREATE TABLE IF not EXISTS s_longtext
(id                      int
   CONSTRAINT s_longtext_id_nn NOT NULL,
 use_filename              VARCHAR(20),
 filename                  VARCHAR(255),
 text                       VARCHAR(2000)
  );
insert into s_longtext values(1,'李','小龙','截拳道大师');

drop table if exists lesli;
create table lesli as select text as text from s_longtext;
select * from lesli;
drop table if exists lesli;
DROP TABLE IF EXISTS s_longtext;
 
