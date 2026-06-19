--  @owner: Lidiankun
-- 测试固定长度数组类型的下标赋值
UPDATE point_tbl SET f1[0] = 10 WHERE f1 IS NULL RETURNING *;

-- 测试固定长度数组类型的插入
INSERT INTO point_tbl(f1[0]) VALUES(0) RETURNING *;

-- 测试固定长度数组类型的NULL赋值（会被忽略）
UPDATE point_tbl SET f1[0] = NULL WHERE f1::text = '(10,10)'::point::text RETURNING *;

-- 测试固定长度数组类型的非NULL赋值
UPDATE point_tbl SET f1[0] = -10, f1[1] = -10 WHERE f1::text = '(10,10)'::point::text RETURNING *;

-- 测试固定长度数组类型的扩展失败情况
UPDATE point_tbl SET f1[3] = 10 WHERE f1::text = '(-10,-10)'::point::text RETURNING *;