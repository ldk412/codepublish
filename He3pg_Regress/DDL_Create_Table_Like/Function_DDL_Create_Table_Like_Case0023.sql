-- @testpoint: Regress, Function, DML_Create_Table_Like
-- @owner: huangwei
-- 清理测试表，预期成功
DROP TABLE IF EXISTS has_oid, no_oid, like_test, like_test2, like_test3,
  like_test4, like_test5;

DROP TABLE inhf;
DROP TABLE inhx;
