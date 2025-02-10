-- @testpoint: Regress, Function, Transaction_Eric
-- @owner: zhongshikang 
-- 执行 Broadcast 测试，预期成功
SELECT COUNT(*) AS count
  FROM (SELECT generate_series(501, 530) AS jkey FROM small_table) foo
    JOIN small_table USING(jkey);