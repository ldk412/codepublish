-- @testpoint: Regress, Function, Storage_Without_Oid
-- @owner: huangwei
-- 插入数据并验证 OID 存在，预期成功
INSERT INTO wo SELECT i+1, n1, n2, n3, n4, n5, n6, n7 FROM wi;  -- 插入数据
INSERT INTO wi SELECT i+1, n1, n2, n3, n4, n5, n6, n7 FROM wo;  -- 插入数据
SELECT count(*) FROM wi;  -- 验证数据存在