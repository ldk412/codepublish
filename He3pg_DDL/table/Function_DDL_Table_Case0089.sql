-- @owner: jikang
-- @testpoint: 创建带DEFAULT约束的表(列级),默认值和数据类型不匹配合理报错
DROP TABLE IF EXISTS tab_11;
--ERROR:  invalid input syntax for type numeric: "aaa"
CREATE TABLE tab_11
(id                     numeric(7)  DEFAULT 'aaa',
 use_filename              VARCHAR(20) ,
 filename                  VARCHAR(255),
 text                       VARCHAR(2000)
 );


