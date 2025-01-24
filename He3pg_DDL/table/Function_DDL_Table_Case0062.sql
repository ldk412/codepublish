
-- @testpoint: create table和LIKE INCLUDING RELOPTIONS参数结合使用
-- @owner: jikang


DROP TABLE IF EXISTS tab_12;
CREATE TABLE tab_12
(id                      numeric(7)
   CONSTRAINT tab_12_id_nn NOT NULL,
 use_filename              VARCHAR(20),
 filename                  VARCHAR(255),
 text                       VARCHAR(2000)
  )with(FILLFACTOR=50);
insert into tab_12 values(1,'李','小龙','截拳道大师');
create table long (like  tab_12 );
-- create table long (like  tab_12 INCLUDING RELOPTIONS);
drop table if exists tab_12;
drop table if exists long;
