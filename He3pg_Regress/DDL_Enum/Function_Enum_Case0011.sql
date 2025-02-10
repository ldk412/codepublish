-- @testpoint: Regress, Function, Enum
-- @owner: zhangtao

-- 设置搜索路径
SET search_path = collate_tests;



-- 按枚举值排序查询，成功
SELECT enumlabel, enumsortorder
FROM pg_enum
WHERE enumtypid = 'planets'::regtype
ORDER BY enumlabel::planets;