-- @owner: jikang
-- @testpoint: 创建带 唯一约束的行存表字段约束，合理报错
DROP TABLE IF EXISTS tab_12;
-- 列/时序存储不支持约束"UNIQUE"
CREATE TABLE tab_12
(id                     numeric(7) UNIQUE,
 use_filename              VARCHAR(20),
 filename                  VARCHAR(255),
 text                       VARCHAR(2000)
 );

