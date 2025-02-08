-- @testpoint: Regress, Function, SQL_Join, 验证CROSS JOIN基础功能
-- @owner: sunhuiying 
-- step1：创建测试表
CREATE TABLE J1_TBL (i integer);
CREATE TABLE J2_TBL (i integer); -- 更改列名以创建歧义

INSERT INTO J1_TBL VALUES (1),(2),(3);
INSERT INTO J2_TBL VALUES (10),(20);

-- step2：验证笛卡尔积结果
SELECT '' AS "xxx", * FROM J1_TBL CROSS JOIN J2_TBL;  -- expect: 6行数据(3x2组合)

-- step3：验证歧义列名错误
SELECT '' AS "xxx", i FROM J1_TBL CROSS JOIN J2_TBL; -- expect: ERROR: 列名"i"存在歧义

-- step4：验证明确列名查询
SELECT '' AS "xxx", J1_TBL.i, J2_TBL.i FROM J1_TBL CROSS JOIN J2_TBL; -- expect: 6行数据

-- step5：清理环境
DROP TABLE J1_TBL, J2_TBL;

