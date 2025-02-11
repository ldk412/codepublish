-- @testpoint: Regress, Function, DDL_Geometry
-- @owner: zhangwenlin 
用例描述：检查POINT_TBL表中的点是否水平。

-- Step1：使用ishorizontal函数检查点是否水平，成功
SELECT '' AS two, p1.f1
FROM POINT_TBL p1
WHERE ishorizontal(p1.f1, point '(0,0)');

-- Step2：使用?-操作符检查点是否水平，成功
SELECT '' AS two, p1.f1
FROM POINT_TBL p1
WHERE p1.f1 ?- point '(0,0)';