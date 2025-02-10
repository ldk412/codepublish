-- @testpoint: Regress, Function, Jsonb
-- @owner: chenxumei

-- 测试用例95: 验证jsonb_populate_record函数的类型信息缓存功能
-- Step1: 创建临时表jsbpoptest用于存储jsonb数据
CREATE TEMP TABLE jsbpoptest (js jsonb);
-- 预期结果：成功创建临时表jsbpoptest
-- Step2: 向jsbpoptest表中插入包含jsonb数据的记录
INSERT INTO jsbpoptest
SELECT '{
	"jsa": [1, "2", null, 4],
	"rec": {"a": "abc", "c": "01.02.2003", "x": 43.2},
	"reca": [{"a": "abc", "b": 456}, null, {"c": "01.02.2003", "x": 43.2}]
}'::jsonb
FROM generate_series(1, 3);
-- 预期结果：成功插入3条记录到jsbpoptest表
-- Step3: 使用jsonb_populate_record函数将jsonb数据转换为记录
SELECT (jsonb_populate_record(NULL::jsbrec, js)).* FROM jsbpoptest;
-- 预期结果：返回每条记录的字段值
-- Step4: 删除相关类型和域
DROP TYPE jsbrec;
DROP TYPE jsbrec_i_not_null;
DROP DOMAIN jsb_int_not_null;
DROP DOMAIN jsb_int_array_1d;
DROP DOMAIN jsb_int_array_2d;
DROP DOMAIN jb_ordered_pair;
DROP TYPE jb_unordered_pair;
-- 预期结果：成功删除相关类型和域