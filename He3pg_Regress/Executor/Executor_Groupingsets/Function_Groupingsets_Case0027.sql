-- @testpoint: Regress, Function, Groupingsets
-- @owner: lijing3 
--用例描述：测试在分组时，同时包含不可哈希和不可排序列的情况，并包含v列，查看执行计划。
DROP TABLE IF EXISTS gstest4;
CREATE TEMP TABLE gstest4 (id INTEGER, v INTEGER,
                           unhashable_col BIT(4), unsortable_col XID);
INSERT INTO gstest4
VALUES (1, 1, b'0000', '1'), (2, 2, b'0001', '1'),
       (3, 4, b'0010', '2'), (4, 8, b'0011', '2'),
       (5, 16, b'0000', '2'), (6, 32, b'0001', '2'),
       (7, 64, b'0010', '1'), (8, 128, b'0011', '1');
-- 混合哈希和排序的列（带v列，带EXPLAIN）
explain (costs off)
  select unhashable_col, unsortable_col,
         grouping(unhashable_col, unsortable_col),
         count(*), sum(v)
    from gstest4 group by grouping sets ((v,unhashable_col),(v,unsortable_col))
   order by 3,5;
--预期结果：查询能够正常执行，但不会使用哈希聚合。执行计划中不应显示哈希聚合。