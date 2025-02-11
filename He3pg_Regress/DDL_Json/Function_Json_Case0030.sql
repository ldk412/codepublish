-- @testpoint: Regress, Function, Json
-- @owner: zhangtao 

--用例描述：测试 JSON 的 ts_headline 边界情况
--测试空 JSON 值对 ts_headline 的影响，成功
SELECT ts_headline('null'::json, tsquery('aaa & bbb'));

--测试空 JSON 对象对 ts_headline 的影响，成功
SELECT ts_headline('{}'::json, tsquery('aaa & bbb'));

--测试空 JSON 数组对 ts_headline 的影响，成功
SELECT ts_headline('[]'::json, tsquery('aaa & bbb'));
