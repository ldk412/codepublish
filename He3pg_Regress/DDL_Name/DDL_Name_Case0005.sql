-- @testpoint: Regress, Function, Name
-- @owner: chenxumei

-- 测试用例5：解析标识符
-- 用例描述：测试`parse_ident`函数的功能，验证其对不同格式的标识符解析行为，包括带引号的标识符、不带引号的标识符、非法格式的标识符等。
-- Step1：解析普通标识符
DO $$
DECLARE r text[];
BEGIN
  r := parse_ident('Schemax.Tabley');
  RAISE NOTICE '%', format('%I.%I', r[1], r[2]);
END;
$$;
/
-- Step2：解析带引号的标识符
DO $$
DECLARE r text[];
BEGIN
  r := parse_ident('"SchemaX"."TableY"');
  RAISE NOTICE '%', format('%I.%I', r[1], r[2]);
END;
$$;
/
-- Step3：解析普通标识符
SELECT parse_ident('foo.boo');
-- Step4：解析非法格式的标识符（预期失败）
SELECT parse_ident('foo.boo[]');
-- Step5：解析非法格式的标识符（非严格模式下成功）
SELECT parse_ident('foo.boo[]', strict => false);
-- Step6：解析非法格式的标识符（预期失败）
SELECT parse_ident(' ');
-- Step7：解析非法格式的标识符（预期失败）
SELECT parse_ident(' .aaa');
-- Step8：解析非法格式的标识符（预期失败）
SELECT parse_ident(' aaa . ');
-- Step9：解析非法格式的标识符（预期失败）
SELECT parse_ident('aaa.a%b');
-- Step10：解析非法格式的标识符（预期失败）
SELECT parse_ident(E'X\rXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX');
-- Step11：解析超长标识符
SELECT length(a[1]), length(a[2]) from parse_ident('"xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx".yyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyy') as a ;
-- Step12：解析嵌套的标识
SELECT parse_ident(' first . "  second  " ."   third   ". "  ' || repeat('x',66) || '"');
-- Step13：将解析结果强制转换为`name`类型数组
SELECT parse_ident(' first . "  second  " ."   third   ". "  ' || repeat('x',66) || '"')::name[];
-- Step14：解析带有特殊字符的标识符
SELECT parse_ident(E'"c".X XXXX\002XXXXXX');
-- Step15：解析纯数字的标识符
SELECT parse_ident('1020');
-- 预期结果：返回解析后的标识符，可能抛出错误（因为纯数字通常不是有效的标识符）
-- Step16：解析包含点号的数字标识符
SELECT parse_ident('10.20');
-- 预期结果：返回解析后的标识符，可能抛出错误（因为包含点号的数字通常不是有效的标识符）
-- Step17：解析单个点号的标识符
SELECT parse_ident('.');
-- 预期结果：返回解析后的标识符，可能返回单个点号或抛出错误（具体取决于函数实现）
-- Step18：解析以点号开头的数字标识符
SELECT parse_ident('.1020');
-- 预期结果：返回解析后的标识符，可能抛出错误（因为以点号开头的标识符通常不是有效的标识符）
-- Step19：解析以字母开头的标识符
SELECT parse_ident('xxx.1020');
-- 预期结果：失败，无效表示符