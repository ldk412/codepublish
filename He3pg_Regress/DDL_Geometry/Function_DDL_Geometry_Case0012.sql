-- @testpoint: Regress, Function, DDL_Geometry
-- @owner: zhangwenlin 
-- 用例描述：计算两个盒子的边界盒子。

-- Step1：计算两个盒子的边界盒子，成功
SELECT bound_box(a.f1, b.f1)
FROM BOX_TBL a, BOX_TBL b;