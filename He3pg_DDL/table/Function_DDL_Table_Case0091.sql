
-- @testpoint: 列存表的表级主键约束，不支持合理报错
-- @owner: jikang

DROP TABLE IF EXISTS tab_12;
--ERROR:  column/timeseries store unsupport constraint "PRIMARY KEY"
CREATE TABLE tab_12
(id                     numeric(7),
 use_filename              VARCHAR(20),
 filename                  VARCHAR(255),
 text                       VARCHAR(2000),
 PRIMARY KEY (id));

 
