-- @testpoint: Regress, Function, DQL_type_santity
-- @owner: jikang 
-- 测试用例11：检查类型输出例程的参数是否正确
-- 预期结果：查询结果为空，表示没有问题
SELECT p1.oid, p1.typname, p2.oid, p2.proname
FROM pg_type AS p1, pg_proc AS p2
WHERE p1.typoutput = p2.oid AND NOT
    (p2.pronargs = 1 AND
     (p2.proargtypes[0] = p1.oid OR
      (p2.oid = 'array_out'::regproc AND
       p1.typelem != 0 AND p1.typlen = -1)));
-- 预期结果：(0 rows)