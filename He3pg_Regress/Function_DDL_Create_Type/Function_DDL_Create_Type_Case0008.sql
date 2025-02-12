-- @testpoint: Regress, Function, DDL_Create_Type
-- @owner: lidiankun

--测试用例8: 测试类型和列的注释功能。预期结果：成功
--Step1: 给不存在的类型添加注释（应失败）
COMMENT ON TYPE bad IS 'bad comment';

--Step2: 给复合类型添加注释
COMMENT ON TYPE default_test_row IS 'good comment';

--Step3: 删除复合类型的注释
COMMENT ON TYPE default_test_row IS NULL;

--Step4: 给不存在的列添加注释（应失败）
COMMENT ON COLUMN default_test_row.nope IS 'bad comment';

--Step5: 给复合类型的列添加注释
COMMENT ON COLUMN default_test_row.f1 IS 'good comment';

--Step6: 删除复合类型列的注释
COMMENT ON COLUMN default_test_row.f1 IS NULL;



