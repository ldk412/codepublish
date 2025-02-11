-- @testpoint: Regress, Function, Json
-- @owner: zhangtao 

--用例描述：测试 JSON 提取路径
--提取 JSON 对象中的路径值，成功
SELECT json_extract_path('{"f2":{"f3":1},"f4":{"f5":99,"f6":"stringy"}}','f4','f6');

--提取 JSON 对象中的路径值，成功
SELECT json_extract_path('{"f2":{"f3":1},"f4":{"f5":99,"f6":"stringy"}}','f2');

--提取 JSON 数组中的路径值，成功
SELECT json_extract_path('{"f2":["f3",1],"f4":{"f5":99,"f6":"stringy"}}','f2',0::text);

--提取 JSON 数组中的路径值，成功
SELECT json_extract_path('{"f2":["f3",1],"f4":{"f5":99,"f6":"stringy"}}','f2',1::text);

--提取 JSON 对象中的路径值并转换为文本，成功
SELECT json_extract_path_text('{"f2":{"f3":1},"f4":{"f5":99,"f6":"stringy"}}','f4','f6');

--提取 JSON 对象中的路径值并转换为文本，成功
SELECT json_extract_path_text('{"f2":{"f3":1},"f4":{"f5":99,"f6":"stringy"}}','f2');

--提取 JSON 数组中的路径值并转换为文本，成功
SELECT json_extract_path_text('{"f2":["f3",1],"f4":{"f5":99,"f6":"stringy"}}','f2',0::text);

--提取 JSON 数组中的路径值并转换为文本，成功
SELECT json_extract_path_text('{"f2":["f3",1],"f4":{"f5":99,"f6":"stringy"}}','f2',1::text);
