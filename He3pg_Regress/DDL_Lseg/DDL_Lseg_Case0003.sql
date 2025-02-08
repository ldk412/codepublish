-- @testpoint: Regress, Function, Lseg
-- @owner: chenxumei

-- 测试用例3：验证lseg类型的比较运算
-- 用例描述：验证lseg类型的比较运算是否正确，包括小于等于比较
SELECT * FROM LSEG_TBL WHERE s <= lseg '[(1,2),(3,4)]';
-- 预期结果：返回表中所有满足条件的记录，即字段s的值小于等于'[(1,2),(3,4)]'

