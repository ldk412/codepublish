
-- @testpoint: create 列存表table 与 with 子句（COMPRESSION,）
-- @owner: jikang
DROP TABLE IF EXISTS tab_12;
CREATE TABLE tab_12
(id                      numeric(7),
 use_filename              VARCHAR(20)
)with(FILLFACTOR = 50);
drop table if exists tab_12;


DROP TABLE IF EXISTS tab_13;
CREATE TABLE tab_13
(id                      numeric(7),
 name              VARCHAR(20)
  )with(FILLFACTOR = 50);
DROP TABLE IF EXISTS tab_13;

DROP TABLE IF EXISTS tab_14;
CREATE TABLE tab_14
(id                      numeric(7),
 name              VARCHAR(20)
  )with(FILLFACTOR = 50);
DROP TABLE IF EXISTS tab_14;

DROP TABLE IF EXISTS tab_15;
CREATE TABLE tab_15
(id                      numeric(7),
 name              VARCHAR(20)
  )with(FILLFACTOR = 50);
DROP TABLE IF EXISTS tab_15;
