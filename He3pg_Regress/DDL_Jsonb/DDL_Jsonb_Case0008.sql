-- @testpoint: Regress, Function, Jsonb
-- @owner: chenxumei

-- 测试用例8：验证JSONB与任何数组类型的转换
-- 用例描述：验证JSONB与任何数组类型的转换
-- Step1：验证pg_stats表中的histogram_bounds字段
select to_jsonb(histogram_bounds) histogram_bounds
from pg_stats
where attname = 'tmplname' and tablename = 'pg_pltemplate';

