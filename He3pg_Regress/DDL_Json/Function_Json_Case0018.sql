-- @testpoint: Regress, Function, Json
-- @owner: zhangtao 

--用例描述：测试 JSON each 函数
--将 JSON 对象的键值对展开为行，成功
SELECT json_each('{"f1":[1,2,3],"f2":{"f3":1},"f4":null}');

--将 JSON 对象的键值对展开为行，并选择所有列，成功
SELECT * FROM json_each('{"f1":[1,2,3],"f2":{"f3":1},"f4":null,"f5":99,"f6":"stringy"}') q;

--将 JSON 对象的键值对展开为行，并将值转换为文本，成功
SELECT json_each_text('{"f1":[1,2,3],"f2":{"f3":1},"f4":null,"f5":"null"}');

--将 JSON 对象的键值对展开为行，并将值转换为文本，选择所有列，成功
SELECT * FROM json_each_text('{"f1":[1,2,3],"f2":{"f3":1},"f4":null,"f5":99,"f6":"stringy"}') q;
