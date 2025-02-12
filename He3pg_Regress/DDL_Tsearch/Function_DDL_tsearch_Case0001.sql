-- @testpoint: Regress, Function, DDL_tsearch
-- @owner: chaiziqi
-- 测试用例1：检查文本搜索解析器中的零链接条目，预期成功
SELECT oid, prsname
FROM pg_ts_parser
WHERE prsnamespace = 0 OR prsstart = 0 OR prstoken = 0 OR prsend = 0 OR
      -- prsheadline is optional
      prslextype = 0;

