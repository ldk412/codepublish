-- @testpoint: Regress, Function, DML_Arrays
-- @owner: wuxiaofeng 
-- 测试固定长度数组类型
SELECT f1[0:1] FROM POINT_TBL;
SELECT f1[0:] FROM POINT_TBL;
SELECT f1[:1] FROM POINT_TBL;
SELECT f1[:] FROM POINT_TBL;

-- 清理环境