-- @testpoint: Regress, Function, DDL_Tstypes
-- @owner: chaiziqi

-- 测试用例37：测试tsvector的编辑操作（错误输入），预期失败
-- 错误的tsvector编辑操作
-- SELECT ts_delete('a:1 b:2'::tsvector, 'c'); -- 删除的词不存在时，不进行删除
-- SELECT ts_delete('a:1 b:2'::tsvector, ARRAY['a', 'c']); -- 仅删除a
-- SELECT ts_delete('a:1 b:2'::tsvector, ARRAY[NULL]); -- 删除NULL值不受影响
-- SELECT ts_delete('a:1 b:2'::tsvector, ARRAY[]); -- 空数组，报错失败
