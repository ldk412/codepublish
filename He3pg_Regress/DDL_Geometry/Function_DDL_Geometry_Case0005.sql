-- @testpoint: Regress, Function, DDL_Geometry
-- @owner: zhangwenlin 
-- 用例描述：检查POINT_TBL表中的点是否垂直。

-- Step1：使用isvertical函数检查点是否垂直，成功
SELECT '' AS one, p1.f1
FROM POINT_TBL p1
WHERE isvertical(p1.f1, point '(5.1,34.5)');

-- Step2：使用?|操作符检查点是否垂直，成功
SELECT '' AS one, p1.f1
FROM POINT_TBL p1
WHERE p1.f1 ?| point '(5.1,34.5)';