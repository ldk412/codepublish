-- @testpoint: Regress, Function, DML_Arrays
-- @owner: wuxiaofeng 
-- 测试 `string_to_array` 函数
SELECT string_to_array('1|2|3', '|');
SELECT string_to_array('1|2|3|', '|');
SELECT string_to_array('1||2|3||', '||');
SELECT string_to_array('1|2|3', '');
SELECT string_to_array('', '|');
SELECT string_to_array('1|2|3', NULL);
SELECT string_to_array(NULL, '|') IS NULL;
SELECT string_to_array('abc', '');
SELECT string_to_array('abc', '', 'abc');
SELECT string_to_array('abc', ',');
SELECT string_to_array('abc', ',', 'abc');
SELECT string_to_array('1,2,3,4,,6', ',');
SELECT string_to_array('1,2,3,4,,6', ',', '');
SELECT string_to_array('1,2,3,4,*,6', ',', '*');

-- 测试 `array_to_string` 函数
SELECT array_to_string(NULL::int4[], ',') IS NULL;
SELECT array_to_string('{}'::int4[], ',');
SELECT array_to_string(array[1,2,3,4,NULL,6], ',');
SELECT array_to_string(array[1,2,3,4,NULL,6], ',', '*');
SELECT array_to_string(array[1,2,3,4,NULL,6], NULL);
SELECT array_to_string(array[1,2,3,4,NULL,6], ',', NULL);

-- 清理环境