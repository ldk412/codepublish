
-- @testpoint: create 普通表
-- @owner: jikang
DROP TABLE IF EXISTS s_longtext;
CREATE TABLE s_longtext
(id                      int,
 use_filename              VARCHAR(20),
 filename                  VARCHAR(255),
 text                       VARCHAR(2000)
  );
insert into s_longtext values(1,'李','小龙','截拳道大师');
select * from s_longtext;
drop table if exists s_longtext;
