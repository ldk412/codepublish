
-- @testpoint: 创建带非空约束的表(表级合理报错)
-- @owner: jikang

DROP TABLE IF EXISTS tab_12;

CREATE TABLE tab_12
(id                      numeric(7),
 use_filename              VARCHAR(20),
 filename                  VARCHAR(255),
 text                       VARCHAR(2000), not null(id);
