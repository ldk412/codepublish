-- @testpoint: Regress, Function, Money
-- @owner: chenxumei

-- 测试用例11：验证自定义函数cash_words
-- 用例描述：验证自定义函数cash_words的功能，将金额转换为文字描述。
-- Step1：验证cash_words函数
SELECT cash_words(m) FROM money_data;
-- Step2：验证cash_words函数（加上1.23后）
SELECT cash_words(m + '1.23') FROM money_data;
-- 预期结果：第一条查询返回'one hundred twenty-three dollars'，第二条查询返回'one hundred twenty-four dollars and twenty-three cents'

