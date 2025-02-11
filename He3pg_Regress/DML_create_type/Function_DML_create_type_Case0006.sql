-- @testpoint: Regress, Function, DML_create_type
-- @owner: xuhaixia 
-- 给不存在的类型 bad 添加注释，失败
-- 预期失败：类型 "bad" 不存在
COMMENT ON TYPE bad IS 'bad comment';
ERROR:  type "bad" does not exist

-- 给复合类型 default_test_row 添加注释，成功
COMMENT ON TYPE default_test_row IS 'good comment';

-- 将复合类型 default_test_row 的注释设置为 NULL，成功
COMMENT ON TYPE default_test_row IS NULL;

-- 给不存在的列 default_test_row.nope 添加注释，失败
-- 预期失败：关系 "default_test_row" 中没有列 "nope"
COMMENT ON COLUMN default_test_row.nope IS 'bad comment';
ERROR:  column "nope" of relation "default_test_row" does not exist

-- 给复合类型 default_test_row 的列 f1 添加注释，成功
COMMENT ON COLUMN default_test_row.f1 IS 'good comment';

-- 将复合类型 default_test_row 的列 f1 的注释设置为 NULL，成功
COMMENT ON COLUMN default_test_row.f1 IS NULL;