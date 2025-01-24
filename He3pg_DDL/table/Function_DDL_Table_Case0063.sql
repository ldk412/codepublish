
-- @testpoint: create table和LIKE INCLUDING ALL参数结合使用
-- @owner: jikang

DROP TABLE IF EXISTS s_longtext;
CREATE TABLE s_longtext
(id                      numeric(7)
   CONSTRAINT s_longtext_id_nn NOT NULL,
 use_filename              VARCHAR(20),
 filename                  VARCHAR(255),
 text                       VARCHAR(2000)
  );
insert into s_longtext values(1,'李','小龙','截拳道大师');
select * from s_longtext;
create table long (like  s_longtext INCLUDING ALL);
select * from long;
drop table if exists long;
drop table if exists s_longtext;
