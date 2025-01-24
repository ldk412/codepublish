
-- @testpoint: create table和LIKE INCLUDING PARTITION参数结合使用
-- @owner: jikang
DROP TABLE IF EXISTS tab_12;
CREATE TABLE tab_12
(id                      numeric(7)
   CONSTRAINT tab_12_id_nn NOT NULL,
 use_filename              VARCHAR(20),
 filename                  VARCHAR(255),
 text                       VARCHAR(2000)
  )PARTITION BY RANGE(id);

CREATE TABLE p1 PARTITION OF tab_12
    FOR VALUES FROM (-1) TO (30);
CREATE TABLE p2 PARTITION OF tab_12
    FOR VALUES FROM (31) TO (60);
CREATE TABLE p3 PARTITION OF tab_12
    FOR VALUES FROM (61) TO (90);
CREATE TABLE p4 PARTITION OF tab_12
    FOR VALUES FROM (91) TO (101);

insert into tab_12 values(1,'李','小龙','截拳道大师');
create table long (like  tab_12 );
-- CREATE TABLE long (LIKE tab_12 INCLUDING PARTITION);

drop table if exists tab_12;
drop table if exists long;
