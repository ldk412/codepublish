-- @testpoint: Regress, Function, DDL_object_address
-- @owner:jiamin
-- 前置：检查资源是否存在，如存在则清理资源，预期成功
DROP TEXT SEARCH PARSER if exists addr_ts_prs;
-- 测试用例：创建文本搜索解析器，成功
CREATE TEXT SEARCH PARSER addr_ts_prs
    (start = prsd_start, gettoken = prsd_nexttoken, end = prsd_end, lextypes = prsd_lextype);
--清理资源，成功
DROP TEXT SEARCH PARSER   addr_ts_prs;