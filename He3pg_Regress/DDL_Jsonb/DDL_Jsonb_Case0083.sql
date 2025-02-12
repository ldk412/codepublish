-- @testpoint: Regress, Function, Jsonb
-- @owner: chenxumei

-- 测试用例83：验证 jsonb_populate_record 函数对自定义类型 jsbrec 的字段 rec 的复杂填充
-- Step1：验证填充字段 rec 为复杂对象
SELECT rec FROM jsonb_populate_record(
	row(NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,
		row('x',3,'2012-12-31 15:30:56')::jbpop,NULL)::jsbrec,
	'{"rec": {"a": "abc", "c": "01.02.2003", "x": 43.2}}'
) q;
-- 预期结果：失败，date/time field value out of range: "01.02.2003"

