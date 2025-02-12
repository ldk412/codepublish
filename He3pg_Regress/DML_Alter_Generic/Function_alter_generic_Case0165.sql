-- @testpoint: Regress, Function, alter_generic
-- @owner: ruanxiaodong
-- 创建文本搜索解析器，成功
DROP TEXT SEARCH PARSER IF EXISTS alt_ts_prs1;
DROP TEXT SEARCH PARSER IF EXISTS alt_ts_prs1;
CREATE TEXT SEARCH PARSER alt_ts_prs1
    (start = prsd_start, gettoken = prsd_nexttoken, end = prsd_end, lextypes = prsd_lextype);
CREATE TEXT SEARCH PARSER alt_ts_prs2
    (start = prsd_start, gettoken = prsd_nexttoken, end = prsd_end, lextypes = prsd_lextype);