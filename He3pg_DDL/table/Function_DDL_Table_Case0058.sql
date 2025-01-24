
-- @testpoint: create table和LIKE INCLUDING INDEXES参数结合使用
-- @owner: jikang

DROP TABLE IF EXISTS tab_12;
drop table if exists long;
CREATE TABLE tab_12
(id                     numeric(7) CONSTRAINT PK_TAB PRIMARY KEY,
 use_filename              VARCHAR(20) ,
 filename                  VARCHAR(255),
 text                       VARCHAR(2000)
 );


create table long (like  tab_12 INCLUDING INDEXES);
drop table if exists tab_12;
drop table if exists long;
