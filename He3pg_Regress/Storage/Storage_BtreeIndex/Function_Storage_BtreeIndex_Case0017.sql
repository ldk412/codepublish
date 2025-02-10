-- @testpoint: Regress, Function, BtreeIndex
-- @owner: ruanxiaodong
-- 测试vacuum_cleanup_index_scale_factor参数

DROP TABLE IF EXISTS btree_test;
CREATE TABLE btree_test (
    a INT
);

CREATE INDEX btree_idx1 ON btree_test (a) WITH (vacuum_cleanup_index_scale_factor = 40.0);

SELECT reloptions
FROM pg_class
WHERE oid = 'btree_idx1'::regclass;

-- 测试设置无效值
-- 预期错误：无效值
CREATE INDEX btree_idx_err ON btree_test (a) WITH (vacuum_cleanup_index_scale_factor = 'string');

SELECT reloptions
FROM pg_class
WHERE oid = 'btree_idx1'::regclass;