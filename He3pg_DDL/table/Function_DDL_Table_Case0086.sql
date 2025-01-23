-- @owner: jikang
-- @testpoint: 创建带空约束的表(表级),合理报错
DROP TABLE IF EXISTS tab_12;
CREATE TABLE tab_12
(id                      numeric(7) ,
 use_filename              VARCHAR(20),
 filename                  VARCHAR(255),
 text                       VARCHAR(2000), NULL(id)
);


