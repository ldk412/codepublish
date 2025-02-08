-- @testpoint: Regress, Function, SQL_Join, UNION ALL 子选择测试
-- @owner: sunhuiying

-- Step 1: 创建临时表 int8_tbl
CREATE TEMP TABLE int8_tbl (q1 BIGINT, q2 BIGINT);

-- Step 2: 插入数据（增加有效q2值以验证UNION ALL效果）
INSERT INTO int8_tbl VALUES
                         (-4567890123456789, NULL),
                         (123, 100),
                         (456, 200),
                         (4567890123456789, 150);

-- Step 3: 修正后的查询（通过子查询别名访问字段）
SELECT g.g, ss.q1, ss.q2
FROM generate_series(100, 200) g,
     LATERAL (
         SELECT a.q1, a.q2 FROM int8_tbl a WHERE g = a.q1
         UNION ALL
         SELECT b.q1, b.q2 FROM int8_tbl b WHERE g = b.q2
         ) ss
WHERE ss.q1 IS NOT NULL OR ss.q2 IS NOT NULL;  -- 添加过滤条件

/* 预期结果：
 g  |        q1        | q2
----+------------------+-----
100|               123| 100
150| 4567890123456789| 150
200|               456| 200
*/

-- Step 4: 清理临时表
DROP TABLE int8_tbl;