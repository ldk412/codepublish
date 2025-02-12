-- @testpoint: Regress, Function, DDL_Geometry
-- @owner: zhangwenlin 
-- 用例描述：查询BOX_TBL表中几何对象的中心点。
-- Step1：创建表
DROP TABLE IF EXISTS BOX_TBL;
CREATE TABLE BOX_TBL (
                         id SERIAL PRIMARY KEY,
                         f1 BOX
);

-- Step2：插入测试数据
INSERT INTO BOX_TBL (f1) VALUES
                             ('(0,0),(1,1)'),  -- 单位正方形
                             ('(2,2),(4,4)'),  -- 较大的正方形
                             ('(-1,-1),(1,1)'), -- 包含原点的正方形
                             ('(0,0),(0,0)'),  -- 退化的盒子（点）
                             ('(10,10),(20,20)'); -- 较大的正方形
-- Step1：查询BOX_TBL表中几何对象的中心点，成功
SELECT '' AS four, center(f1) AS center
FROM BOX_TBL;

-- Step2：查询BOX_TBL表中几何对象的中心点（使用@@操作符），成功
SELECT '' AS four, (@@ f1) AS center
FROM BOX_TBL;