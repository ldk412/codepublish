-- @testpoint: Regress, Function, Drop_if_exists
-- @owner: zhangtao 


-- 删除不存在的文本搜索解析器，成功
DROP TEXT SEARCH PARSER IF EXISTS test_tsparser_exists;

-- 删除不存在的文本搜索字典，失败
DROP TEXT SEARCH DICTIONARY test_tsdict_exists;  --fail

-- 删除不存在的文本搜索字典，成功（
DROP TEXT SEARCH DICTIONARY IF EXISTS test_tsdict_exists;

-- 创建文本搜索字典，成功
CREATE TEXT SEARCH DICTIONARY test_tsdict_exists (
    TEMPLATE = ispell,
    DictFile = ispell_sample,
    AffFile = ispell_sample
);

-- 删除文本搜索字典，成功
DROP TEXT SEARCH DICTIONARY test_tsdict_exists;





