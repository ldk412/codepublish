
-- @testpoint: 创建表，并指定该表数据不写入预写日志
-- @owner: jikang

DROP TABLE IF EXISTS tab_18;

CREATE UNLOGGED TABLE tab_18
(id               numeric(7),
 name              VARCHAR(20)
);
DROP TABLE IF EXISTS tab_18;
