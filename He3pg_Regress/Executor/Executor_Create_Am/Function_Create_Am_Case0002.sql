-- @testpoint: Regress, Function, Create_Am
-- @owner: zhangtao

-- 尝试创建索引，预期失败：因为操作类（opclass）不存在
CREATE INDEX grect2ind2 ON fast_emp4000 USING gist2 (home_base); --fail