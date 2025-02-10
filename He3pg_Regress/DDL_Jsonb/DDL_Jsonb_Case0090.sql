-- @testpoint: Regress, Function, Jsonb
-- @owner: chenxumei

-- 测试用例90：验证 jsonb_populate_recordset 函数对错误记录类型的处理
-- Step1：验证填充错误记录类型
select * from jsonb_populate_recordset(row(0::int),'[{"a":"1","b":"2"},{"a":"3"}]') q (a text, b text);
-- 预期结果：返回填充后的记录集，每条记录的字段被正确填充
-- Step2：验证填充错误记录类型，使用已存在的记录作为目标
select * from jsonb_populate_recordset(row(0::int,0::int),'[{"a":"1","b":"2"},{"a":"3"}]') q (a text, b text);
-- 预期结果：返回填充后的记录集，每条记录的字段被正确填充
-- Step3：验证填充错误记录类型，使用已存在的记录作为目标
select * from jsonb_populate_recordset(row(0::int,0::int,0::int),'[{"a":"1","b":"2"},{"a":"3"}]') q (a text, b text);
-- 预期结果：返回填充后的记录集，每条记录的字段被正确填充
-- Step4：验证填充错误记录类型，使用已存在的记录作为目标
select * from jsonb_populate_recordset(row(1000000000::int,50::int),'[{"b":"2"},{"a":"3"}]') q (a text, b text);
-- 预期结果：返回填充后的记录集，每条记录的字段被正确填充

-- 测试用例91: 验证jsonb_to_record和jsonb_to_recordset函数的基本功能
-- Step1: 验证jsonb_to_record函数是否可以正确将JSONB对象转换为指定的记录结构
SELECT * FROM jsonb_to_record('{"a":1,"b":"foo","c":"bar"}') AS x(a int, b text, d text);
-- 预期结果：返回a=1, b="foo"，d为NULL（因为JSON中没有d字段）
-- Step2: 验证jsonb_to_recordset函数是否可以正确将JSONB数组转换为记录集
SELECT * FROM jsonb_to_recordset('[{"a":1,"b":"foo","d":false},{"a":2,"b":"bar","c":true}]') AS x(a int, b text, c boolean);
-- 预期结果：返回两条记录，分别对应JSON数组中的两个对象
-- Step3: 验证jsonb_to_record函数对嵌套JSONB对象的处理
SELECT *, c IS NULL AS c_is_null FROM jsonb_to_record('{"a":1, "b":{"c":16, "d":2}, "x":8, "ca": ["1 2", 3], "ia": [[1,2],[3,4]], "r": {"a": "aaa", "b": 123}}'::jsonb) AS t(a int, b jsonb, c text, x int, ca char(5)[], ia int[][], r jbpop);
-- 预期结果：返回记录，其中c_is_null为TRUE（因为JSON中没有c字段）
-- Step4: 验证jsonb_to_recordset函数对嵌套JSONB对象的处理
SELECT *, c IS NULL AS c_is_null FROM jsonb_to_recordset('[{"a":1, "b":{"c":16, "d":2}, "x":8}]'::jsonb) AS t(a int, b jsonb, c text, x int);
-- 预期结果：返回记录，其中c_is_null为TRUE（因为JSON中没有c字段）

-- 测试用例92: 验证jsonb_to_record函数对不同类型的字段处理
-- Step1: 验证jsonb_to_record函数对NULL值的处理
SELECT * FROM jsonb_to_record('{"ia": null}') AS x(ia _int4);
-- 预期结果：返回ia为NULL
-- Step2: 验证jsonb_to_record函数对整数值的处理
SELECT * FROM jsonb_to_record('{"ia": 123}') AS x(ia _int4);
-- 预期结果：返回ia=123
-- Step3: 验证jsonb_to_record函数对数组值的处理
SELECT * FROM jsonb_to_record('{"ia": [1, "2", null, 4]}') AS x(ia _int4);
-- 预期结果：返回ia数组，包含1, 2, NULL, 4
-- Step4: 验证jsonb_to_record函数对二维数组值的处理
SELECT * FROM jsonb_to_record('{"ia": [[1, 2], [3, 4]]}') AS x(ia _int4);
-- 预期结果：返回ia数组，包含[[1, 2], [3, 4]]
-- Step5: 验证jsonb_to_record函数对不规则数组值的处理
SELECT * FROM jsonb_to_record('{"ia": [[1], 2]}') AS x(ia _int4);
-- 预期结果：返回ia数组，包含[[1], 2]
-- Step6: 验证jsonb_to_record函数对嵌套数组值的处理
SELECT * FROM jsonb_to_record('{"ia": [[1], [2, 3]]}') AS x(ia _int4);
-- 预期结果：返回ia数组，包含[[1], [2, 3]]

-- 测试用例93: 验证jsonb_to_record函数对多维数组的处理
-- Step1: 验证jsonb_to_record函数对一维数组的处理
SELECT * FROM jsonb_to_record('{"ia2": [1, 2, 3]}') AS x(ia2 int[][]);
-- 预期结果：返回ia2数组，包含[1, 2, 3]
-- Step2: 验证jsonb_to_record函数对二维数组的处理
SELECT * FROM jsonb_to_record('{"ia2": [[1, 2], [3, 4]]}') AS x(ia2 int4[][]);
-- 预期结果：返回ia2数组，包含[[1, 2], [3, 4]]
-- Step3: 验证jsonb_to_record函数对三维数组的处理
SELECT * FROM jsonb_to_record('{"ia2": [[[1], [2], [3]]]}') AS x(ia2 int4[][]);
-- 预期结果：返回ia2数组，包含[[[1], [2], [3]]]

-- 测试用例94: 验证jsonb_to_record函数对嵌套JSONB对象的处理
-- Step1: 验证jsonb_to_record函数对嵌套JSONB对象的处理
SELECT * FROM jsonb_to_record('{"out": {"key": 1}}') AS x(out json);
-- 预期结果：返回out={"key": 1}
-- Step2: 验证jsonb_to_record函数对嵌套JSONB数组的处理
SELECT * FROM jsonb_to_record('{"out": [{"key": 1}]}') AS x(out json);
-- 预期结果：返回out=[{"key": 1}]
-- Step3: 验证jsonb_to_record函数对嵌套JSONB字符串的处理
SELECT * FROM jsonb_to_record('{"out": "{\"key\": 1}"}') AS x(out json);
-- 预期结果：返回out="{"key": 1}"
-- Step4: 验证jsonb_to_record函数对嵌套JSONB对象的处理（jsonb类型）
SELECT * FROM jsonb_to_record('{"out": {"key": 1}}') AS x(out jsonb);
-- 预期结果：返回out={"key": 1}
-- Step5: 验证jsonb_to_record函数对嵌套JSONB数组的处理（jsonb类型）
SELECT * FROM jsonb_to_record('{"out": [{"key": 1}]}') AS x(out jsonb);
-- 预期结果：返回out=[{"key": 1}]
-- Step6: 验证jsonb_to_record函数对嵌套JSONB字符串的处理（jsonb类型）
SELECT * FROM jsonb_to_record('{"out": "{\"key\": 1}"}') AS x(out jsonb);
-- 预期结果：返回out="{"key": 1}"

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

-- 测试用例96: 验证jsonb的索引功能
-- Step1: 查询符合条件的记录数
SELECT count(*) FROM testjsonb WHERE j @> '{"wait":null}';
-- 预期结果：返回符合条件的记录数
SELECT count(*) FROM testjsonb WHERE j @> '{"wait":"CC"}';
-- 预期结果：返回符合条件的记录数
SELECT count(*) FROM testjsonb WHERE j @> '{"wait":"CC", "public":true}';
-- 预期结果：返回符合条件的记录数
SELECT count(*) FROM testjsonb WHERE j @> '{"age":25}';
-- 预期结果：返回符合条件的记录数
SELECT count(*) FROM testjsonb WHERE j @> '{"age":25.0}';
-- 预期结果：返回符合条件的记录数
SELECT count(*) FROM testjsonb WHERE j ? 'public';
-- 预期结果：返回符合条件的记录数
SELECT count(*) FROM testjsonb WHERE j ? 'bar';
-- 预期结果：返回符合条件的记录数
SELECT count(*) FROM testjsonb WHERE j ?| ARRAY['public','disabled'];
-- 预期结果：返回符合条件的记录数
SELECT count(*) FROM testjsonb WHERE j ?& ARRAY['public','disabled'];
-- 预期结果：返回符合条件的记录数
-- Step2: 创建GIN索引并禁用顺序扫描
CREATE INDEX jidx ON testjsonb USING gin (j);
SET enable_seqscan = off;
-- 预期结果：成功创建GIN索引并禁用顺序扫描
-- Step3: 使用GIN索引查询符合条件的记录数
SELECT count(*) FROM testjsonb WHERE j @> '{"wait":null}';
-- 预期结果：返回符合条件的记录数
SELECT count(*) FROM testjsonb WHERE j @> '{"wait":"CC"}';
-- 预期结果：返回符合条件的记录数
SELECT count(*) FROM testjsonb WHERE j @> '{"wait":"CC", "public":true}';
-- 预期结果：返回符合条件的记录数
SELECT count(*) FROM testjsonb WHERE j @> '{"age":25}';
-- 预期结果：返回符合条件的记录数
SELECT count(*) FROM testjsonb WHERE j @> '{"age":25.0}';
-- 预期结果：返回符合条件的记录数
SELECT count(*) FROM testjsonb WHERE j @> '{"array":["foo"]}';
-- 预期结果：返回符合条件的记录数
SELECT count(*) FROM testjsonb WHERE j @> '{"array":["bar"]}';
-- 预期结果：返回符合条件的记录数
SELECT count(*) FROM testjsonb WHERE j @> '{}';
-- 预期结果：返回符合条件的记录数
SELECT count(*) FROM testjsonb WHERE j ? 'public';
-- 预期结果：返回符合条件的记录数
SELECT count(*) FROM testjsonb WHERE j ? 'bar';
-- 预期结果：返回符合条件的记录数
SELECT count(*) FROM testjsonb WHERE j ?| ARRAY['public','disabled'];
-- 预期结果：返回符合条件的记录数
SELECT count(*) FROM testjsonb WHERE j ?& ARRAY['public','disabled'];
-- 预期结果：返回符合条件的记录数

-- 测试用例97: 验证jsonb数组元素的索引功能
-- Step1: 创建GIN索引用于数组元素的查询
CREATE INDEX jidx_array ON testjsonb USING gin((j->'array'));
-- 预期结果：成功创建GIN索引
-- Step2: 查询数组中包含特定元素的记录数
SELECT count(*) FROM testjsonb WHERE j->'array' ? 'bar';
-- 预期结果：返回符合条件的记录数
-- Step3: 验证类型敏感的数组元素查询
SELECT count(*) FROM testjsonb WHERE j->'array' ? '5'::text;
-- 预期结果：返回0，因为数组中没有字符串类型的'5'
-- Step4: 验证数组中包含特定标量值的记录数
SELECT count(*) FROM testjsonb WHERE j->'array' @> '5'::jsonb;
-- 预期结果：返回符合条件的记录数

-- 测试用例98: 重置顺序扫描设置
-- Step1: 重置顺序扫描设置
RESET enable_seqscan;
-- 预期结果：恢复默认的顺序扫描设置

-- 测试用例99: 验证jsonb的键值对提取功能
-- Step1: 统计所有键的出现次数
SELECT count(*) FROM (SELECT (jsonb_each(j)).key FROM testjsonb) AS wow;
-- 预期结果：返回所有键的出现次数
-- Step2: 统计每个键的出现次数并按次数降序排列
SELECT key, count(*) FROM (SELECT (jsonb_each(j)).key FROM testjsonb) AS wow GROUP BY key ORDER BY count DESC, key;
-- 预期结果：返回每个键的出现次数并按次数降序排列

-- 测试用例100: 验证jsonb的排序和哈希聚合功能
-- Step1: 统计testjsonb表中不同jsonb值的数量
SELECT count(distinct j) FROM testjsonb;
-- 预期结果：返回testjsonb表中不同jsonb值的数量
-- Step2: 禁用哈希聚合，统计联合查询后分组的记录数
SET enable_hashagg = off;
SELECT count(*) FROM (SELECT j FROM (SELECT * FROM testjsonb UNION ALL SELECT * FROM testjsonb) js GROUP BY j) js2;
-- 预期结果：返回联合查询后分组的记录数
-- Step3: 启用哈希聚合，统计联合查询后分组的记录数
SET enable_hashagg = on;
SELECT count(*) FROM (SELECT j FROM (SELECT * FROM testjsonb UNION ALL SELECT * FROM testjsonb) js GROUP BY j) js2;
-- 预期结果：返回联合查询后分组的记录数
-- Step4: 禁用排序，统计联合查询后分组的记录数
SET enable_sort = off;
SELECT count(*) FROM (SELECT j FROM (SELECT * FROM testjsonb UNION ALL SELECT * FROM testjsonb) js GROUP BY j) js2;
-- 预期结果：返回联合查询后分组的记录数
-- Step5: 测试distinct操作
SELECT distinct * FROM (values (jsonb '{}' || ''::text),('{}')) v(j);
-- 预期结果：返回distinct后的jsonb值
-- Step6: 恢复默认的哈希聚合和排序设置
RESET enable_hashagg;
RESET enable_sort;
-- 预期结果：恢复默认设置

-- 测试用例101: 验证jsonb的btree索引功能
-- Step1: 删除现有索引
DROP INDEX jidx;
DROP INDEX jidx_array;
-- 预期结果：成功删除现有索引
-- Step2: 创建btree索引并禁用顺序扫描
CREATE INDEX jidx ON testjsonb USING btree (j);
SET enable_seqscan = off;
-- 预期结果：成功创建btree索引并禁用顺序扫描
-- Step3: 查询符合条件的记录数
SELECT count(*) FROM testjsonb WHERE j > '{"p":1}';
-- 预期结果：返回符合条件的记录数
SELECT count(*) FROM testjsonb WHERE j = '{"pos":98, "line":371, "node":"CBA", "indexed":true}';
-- 预期结果：返回符合条件的记录数

-- 测试用例102: 验证jsonb的GIN路径操作类索引功能
-- Step1: 删除现有btree索引
DROP INDEX jidx;
-- 预期结果：成功删除btree索引
-- Step2: 创建GIN路径操作类索引并禁用顺序扫描
CREATE INDEX jidx ON testjsonb USING gin (j jsonb_path_ops);
SET enable_seqscan = off;
-- 预期结果：成功创建GIN路径操作类索引并禁用顺序扫描
-- Step3: 查询符合条件的记录数
SELECT count(*) FROM testjsonb WHERE j @> '{"wait":null}';
-- 预期结果：返回符合条件的记录数
SELECT count(*) FROM testjsonb WHERE j @> '{"wait":"CC"}';
-- 预期结果：返回符合条件的记录数
SELECT count(*) FROM testjsonb WHERE j @> '{"wait":"CC", "public":true}';
-- 预期结果：返回符合条件的记录数
SELECT count(*) FROM testjsonb WHERE j @> '{"age":25}';
-- 预期结果：返回符合条件的记录数
SELECT count(*) FROM testjsonb WHERE j @> '{"age":25.0}';
-- 预期结果：返回符合条件的记录数
SELECT count(*) FROM testjsonb WHERE j @> '{}';
-- 预期结果：返回符合条件的记录数
-- Step4: 恢复默认的顺序扫描设置
RESET enable_seqscan;
-- 预期结果：恢复默认设置
-- Step5: 删除GIN路径操作类索引
DROP INDEX jidx;
-- 预期结果：成功删除GIN路径操作类索引

-- 测试用例103: 验证jsonb的嵌套测试功能
-- Step1: 测试jsonb对象的嵌套结构
SELECT '{"ff":{"a":12,"b":16}}'::jsonb;
-- 预期结果：返回jsonb对象{"ff":{"a":12,"b":16}}
SELECT '{"ff":{"a":12,"b":16},"qq":123}'::jsonb;
-- 预期结果：返回jsonb对象{"ff":{"a":12,"b":16},"qq":123}
SELECT '{"aa":["a","aaa"],"qq":{"a":12,"b":16,"c":["c1","c2"],"d":{"d1":"d1","d2":"d2","d1":"d3"}}}'::jsonb;
-- 预期结果：返回jsonb对象{"aa":["a","aaa"],"qq":{"a":12,"b":16,"c":["c1","c2"],"d":{"d1":"d1","d2":"d2","d1":"d3"}}}
SELECT '{"aa":["a","aaa"],"qq":{"a":"12","b":"16","c":["c1","c2"],"d":{"d1":"d1","d2":"d2"}}}'::jsonb;
-- 预期结果：返回jsonb对象{"aa":["a","aaa"],"qq":{"a":"12","b":"16","c":["c1","c2"],"d":{"d1":"d1","d2":"d2"}}}
SELECT '{"aa":["a","aaa"],"qq":{"a":"12","b":"16","c":["c1","c2",["c3"],{"c4":4}],"d":{"d1":"d1","d2":"d2"}}}'::jsonb;
-- 预期结果：返回jsonb对象{"aa":["a","aaa"],"qq":{"a":"12","b":"16","c":["c1","c2",["c3"],{"c4":4}],"d":{"d1":"d1","d2":"d2"}}}
SELECT '{"ff":["a","aaa"]}'::jsonb;
-- 预期结果：返回jsonb对象{"ff":["a","aaa"]}
-- Step2: 测试jsonb对象的字段访问
SELECT
  '{"ff":{"a":12,"b":16},"qq":123,"x":[1,2],"Y":null}'::jsonb -> 'ff',
  '{"ff":{"a":12,"b":16},"qq":123,"x":[1,2],"Y":null}'::jsonb -> 'qq',
  ('{"ff":{"a":12,"b":16},"qq":123,"x":[1,2],"Y":null}'::jsonb -> 'Y') IS NULL AS f,
  ('{"ff":{"a":12,"b":16},"qq":123,"x":[1,2],"Y":null}'::jsonb ->> 'Y') IS NULL AS t,
   '{"ff":{"a":12,"b":16},"qq":123,"x":[1,2],"Y":null}'::jsonb -> 'x';
-- 预期结果：依次返回jsonb对象{"a":12,"b":16}、123、True、True、[1,2]

-- 测试用例103: 验证jsonb的嵌套包含关系
-- Step1: 测试jsonb对象的嵌套包含关系
SELECT '{"a":[1,2],"c":"b"}'::jsonb @> '{"a":[1,2]}';
-- 预期结果：返回True
SELECT '{"a":[2,1],"c":"b"}'::jsonb @> '{"a":[1,2]}';
-- 预期结果：返回True
SELECT '{"a":{"1":2},"c":"b"}'::jsonb @> '{"a":[1,2]}';
-- 预期结果：返回False
SELECT '{"a":{"2":1},"c":"b"}'::jsonb @> '{"a":[1,2]}';
-- 预期结果：返回False
SELECT '{"a":{"1":2},"c":"b"}'::jsonb @> '{"a":{"1":2}}';
-- 预期结果：返回True
SELECT '{"a":{"2":1},"c":"b"}'::jsonb @> '{"a":{"1":2}}';
-- 预期结果：返回False
SELECT '["a","b"]'::jsonb @> '["a","b","c","b"]';
-- 预期结果：返回False
SELECT '["a","b","c","b"]'::jsonb @> '["a","b"]';
-- 预期结果：返回True
SELECT '["a","b","c",[1,2]]'::jsonb @> '["a",[1,2]]';
-- 预期结果：返回True
SELECT '["a","b","c",[1,2]]'::jsonb @> '["b",[1,2]]';
-- 预期结果：返回True
-- Step2: 测试jsonb数组的嵌套包含关系
SELECT '{"a":[1,2],"c":"b"}'::jsonb @> '{"a":[1]}';
-- 预期结果：返回True
SELECT '{"a":[1,2],"c":"b"}'::jsonb @> '{"a":[2]}';
-- 预期结果：返回True
SELECT '{"a":[1,2],"c":"b"}'::jsonb @> '{"a":[3]}';
-- 预期结果：返回False
'{"a":[1,2,{"c":3,"x":4}],"c":"b"}'::jsonb @> '{"a":[{"c":3}]}';
-- 预期结果：返回True
SELECT '{"a":[1,2,{"c":3,"x":4}],"c":"b"}'::jsonb @> '{"a":[{"x":4}]}';
-- 预期结果：返回True
SELECT '{"a":[1,2,{"c":3,"x":4}],"c":"b"}'::jsonb @> '{"a":[{"x":4},3]}';
-- 预期结果：返回True
SELECT '{"a":[1,2,{"c":3,"x":4}],"c":"b"}'::jsonb @> '{"a":[{"x":4},1]}';
-- 预期结果：返回True

