-- @testpoint: Regress, Function, Name
-- @owner: chenxumei

-- 测试用例3：查询`name`类型数据
-- 用例描述：查询`NAME_TBL`表中的所有数据，验证数据的存储和截断情况，并使用不同的条件查询数据，验证`name`类型的比较和匹配行为。
-- Step1：查询所有数据
SELECT '' AS seven, * FROM NAME_TBL;
-- Step2：查询不等于指定值的数据
SELECT '' AS six, c.f1 FROM NAME_TBL c WHERE c.f1 <> '1234567890ABCDEFGHIJKLMNOPQRSTUVWXYZ1234567890ABCDEFGHIJKLMNOPQR';
-- Step3：查询等于指定值的数据
SELECT '' AS one, c.f1 FROM NAME_TBL c WHERE c.f1 = '1234567890ABCDEFGHIJKLMNOPQRSTUVWXYZ1234567890ABCDEFGHIJKLMNOPQR';
-- Step4：查询小于指定值的数据
SELECT '' AS three, c.f1 FROM NAME_TBL c WHERE c.f1 < '1234567890ABCDEFGHIJKLMNOPQRSTUVWXYZ1234567890ABCDEFGHIJKLMNOPQR';
-- Step5：查询小于等于指定值的数据
SELECT '' AS four, c.f1 FROM NAME_TBL c WHERE c.f1 <= '1234567890ABCDEFGHIJKLMNOPQRSTUVWXYZ1234567890ABCDEFGHIJKLMNOPQR';
-- Step6：查询大于指定值的数据
SELECT '' AS three, c.f1 FROM NAME_TBL c WHERE c.f1 > '1234567890ABCDEFGHIJKLMNOPQRSTUVWXYZ1234567890ABCDEFGHIJKLMNOPQR';
-- Step7：查询大于等于指定值的数据
SELECT '' AS four, c.f1 FROM NAME_TBL c WHERE c.f1 >= '1234567890ABCDEFGHIJKLMNOPQRSTUVWXYZ1234567890ABCDEFGHIJKLMNOPQR';
-- Step8：查询符合正则表达式的数据
SELECT '' AS seven, c.f1 FROM NAME_TBL c WHERE c.f1 ~ '.*';
-- Step9：查询不符合正则表达式的数据
SELECT '' AS zero, c.f1 FROM NAME_TBL c WHERE c.f1 !~ '.*';
-- Step10：查询包含数字的数据
SELECT '' AS three, c.f1 FROM NAME_TBL c WHERE c.f1 ~ '[0-9]';
-- Step11：查询包含特定字符串的数据
SELECT '' AS two, c.f1 FROM NAME_TBL c WHERE c.f1 ~ '.*asdf.*';
-- 预期结果：查询结果符合`name`类型的比较规则，包括字符串截断后的比较。正则表达式查询能够正确匹配符合条件的数据。

