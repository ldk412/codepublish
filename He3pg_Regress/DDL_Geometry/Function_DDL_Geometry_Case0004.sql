-- @testpoint: Regress, Function, DDL_Geometry
-- @owner: zhangwenlin 
-- 用例描述：检查POINT_TBL表中的点是否水平。
DROP TABLE IF EXISTS POINT_TBL;
-- Step1：创建表
CREATE TABLE POINT_TBL (
                           id SERIAL PRIMARY KEY,
                           f1 POINT
);

-- Step2：插入测试数据
INSERT INTO POINT_TBL (f1) VALUES
                               ('(0,0)'),  -- 原点
                               ('(1,1)'),  -- 单位点
                               ('(-1,-1)'), -- 负方向单位点
                               ('(5,5)'),  -- 较远的点
                               ('(10,10)'), -- 更远的点
                               ('(0,5)'),  -- y轴上的点
                               ('(5,0)');  -- x轴上的点
-- Step1：使用ishorizontal函数检查点是否水平，成功
SELECT '' AS two, p1.f1
FROM POINT_TBL p1
WHERE ishorizontal(p1.f1, point '(0,0)');

-- Step2：使用?-操作符检查点是否水平，成功
SELECT '' AS two, p1.f1
FROM POINT_TBL p1
WHERE p1.f1 ?- point '(0,0)';