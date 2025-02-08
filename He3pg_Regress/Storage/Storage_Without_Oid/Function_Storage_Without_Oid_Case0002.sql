-- @testpoint: Regress, Function, Storage_Without_Oid
-- @owner: huangwei
-- 创建不带 OID 的表并插入数据，预期成功

-- 创建表并插入数据，预期成功
DROP TABLE IF EXISTS wo;
CREATE TABLE wo (
                    i INT,
                    n1 INT, n2 INT, n3 INT, n4 INT,
                    n5 INT, n6 INT, n7 INT
);
INSERT INTO wo SELECT i, n1, n2, n3, n4, n5, n6, n7 FROM wi;  -- 插入初始值