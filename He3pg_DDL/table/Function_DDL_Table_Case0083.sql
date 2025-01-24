
-- @testpoint: 创建带 PARTIAL CLUSTER KEY 约束的行存表，合理报错
-- @owner: jikang

DROP TABLE IF EXISTS tab_12;
CREATE TABLE tab_12
(id                      numeric(7),
 use_filename              VARCHAR(20),
 filename                  VARCHAR(255),
 text                       VARCHAR(2000),
 PARTIAL CLUSTER KEY (id));
