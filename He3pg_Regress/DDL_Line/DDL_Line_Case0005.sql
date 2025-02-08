-- @testpoint: Regress, Function, Line
-- @owner: chenxumei

-- 测试用例5：验证line类型与lseg类型的距离计算
-- 用例描述：验证line类型与lseg类型的距离计算是否正确，计算字段s与线段'[(0.1,0.1),(0.2,0.2)]'的距离，并筛选距离小于1的记录。
SELECT * FROM LINE_TBL WHERE (lseg '[(0.1,0.1),(0.2,0.2)]' <-> s) < 1;
-- 预期结果：返回表中所有满足条件的记录，即字段s与线段'[(0.1,0.1),(0.2,0.2)]'的距离小于1

