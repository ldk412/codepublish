-- @testpoint: Regress, Function, BtreeIndex
-- @owner: ruanxiaodong
-- 测试B树页面删除（特别是非叶子页面的删除），预期成功

DROP TABLE IF EXISTS btree_tall_tbl;
CREATE TABLE btree_tall_tbl (
    id INT4,
    t TEXT
);

CREATE INDEX btree_tall_idx ON btree_tall_tbl (id, t) WITH (fillfactor = 10);

INSERT INTO btree_tall_tbl
SELECT g,
       g::text || '_' || (SELECT STRING_AGG(MD5(i::text), '_') FROM generate_series(1, 50) i)
FROM generate_series(1, 100) g;

-- 删除大部分条目，并运行VACUUM，这将导致页面删除
DELETE FROM btree_tall_tbl
WHERE id < 950;

VACUUM btree_tall_tbl;

-- 测试B树插入时的元页面更新（XLOG_BTREE_INSERT_META WAL记录类型）
-- VACUUM应该已经将叶子页面转换为快速根页面。我们只需要插入一些行来导致快速根页面分裂
INSERT INTO btree_tall_tbl (id, t)
SELECT g, REPEAT('x', 100)
FROM generate_series(1, 500) g;

DROP TABLE IF EXISTS btree_tall_tbl;