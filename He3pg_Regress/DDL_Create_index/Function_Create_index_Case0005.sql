-- @testpoint: Regress, Function, Create_index
-- @owner: zhangtao 
-- 用例描述：创建GiST索引
-- 设置搜索路径
SET search_path = collate_tests;
CREATE TABLE fast_emp4000 (
                              home_base	 box
);


-- 创建GiST索引，成功
CREATE INDEX grect2ind ON fast_emp4000 USING gist (home_base);

--清理环境
drop table fast_emp4000;