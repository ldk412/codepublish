
-- @testpoint: create table 与 with 子句（ORIENTATION）
-- @owner: jikang
DROP TABLE IF EXISTS tab_12;
CREATE TABLE tab_12
(id                      NUMERIC(7)
   CONSTRAINT tab_12_id_nn NOT NULL,
 use_filename              VARCHAR(20),
 filename                  VARCHAR(255),
 text                       VARCHAR(2000)
  )with(ORIENTATION=COLUMN);
insert into tab_12 values(1,'李','小龙','截拳道大师');

drop table if exists tab_12;
