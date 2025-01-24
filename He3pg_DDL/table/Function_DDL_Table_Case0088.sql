
-- @testpoint: 创建带DEFAULT约束的表(表级合理报错)
-- @owner: jikang
DROP TABLE IF EXISTS tab_11;
--ERROR:  syntax error at or near "DEFAULT"
CREATE TABLE tab_11
(id                     numeric(7) ,
 use_filename              VARCHAR(20) ,
 filename                  VARCHAR(255),
 text                       VARCHAR(2000),
 default 'aaa' (filename)
 );
