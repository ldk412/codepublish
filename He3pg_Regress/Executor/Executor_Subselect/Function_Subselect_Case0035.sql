-- @testpoint: Regress, Function, Subselect
-- @owner: zhangwenlin 
-- 测试 IN-join 处理与子查询提升的交互，成功
SELECT * FROM foo WHERE id IN
    (SELECT id2 FROM (SELECT id1, id2 FROM bar UNION
                      SELECT id1, id2 FROM bar) AS s);