-- @testpoint: Regress, Function, Storage_Without_Oid
-- @owner: huangwei
-- 创建不带有OID 的表并插入数据
-- pg12以上不支持WITH OIDS

-- 创建表并插入数据，预期成功

DROP TABLE IF EXISTS wi;
CREATE TABLE wi (
                    i INT,
                    n1 INT, n2 INT, n3 INT, n4 INT,
                    n5 INT, n6 INT, n7 INT
);
INSERT INTO wi VALUES (1, 1, 1, 1, 1, 1, 1, 1);  -- 插入初始值