-- @testpoint: Regress, Function, Jsonb
-- @owner: chenxumei

-- 测试用例103：验证jsonb的嵌套测试功能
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

