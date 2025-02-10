-- @testpoint: Regress, Function, Groupingsets
-- @owner: lijing3 
--用例描述：测试在使用CUBE分组时，是否尝试对结果进行哈希优化。
DROP TABLE IF EXISTS gstest4;
CREATE TEMP TABLE gstest4 (id INTEGER, v INTEGER,
                           unhashable_col BIT(4), unsortable_col XID);
INSERT INTO gstest4
VALUES (1, 1, b'0000', '1'), (2, 2, b'0001', '1'),
       (3, 4, b'0010', '2'), (4, 8, b'0011', '2'),
       (5, 16, b'0000', '2'), (6, 32, b'0001', '2'),
       (7, 64, b'0010', '1'), (8, 128, b'0011', '1');
-- 不应尝试哈希
explain (costs off)
  select a, b, grouping(a,b), array_agg(v order by v)
    from gstest1 group by cube(a,b);
--预期结果：查询能够正常执行，但不会使用哈希聚合。