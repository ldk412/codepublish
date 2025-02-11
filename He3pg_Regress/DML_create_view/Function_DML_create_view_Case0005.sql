-- @testpoint: Regress, Function, DML_create_view
-- @owner: xuhaixia 
-- 创建表 view_base_table，成功
CREATE TABLE view_base_table (key int PRIMARY KEY, data varchar(20));

-- 创建视图 key_dependent_view，成功
CREATE VIEW key_dependent_view AS
   SELECT * FROM view_base_table GROUP BY key;

-- 尝试删除表 view_base_table 的主键约束，失败
-- 预期失败：不能删除表 view_base_table 上的约束 view_base_table_pkey，因为其他对象依赖于它
ALTER TABLE view_base_table DROP CONSTRAINT view_base_table_pkey;
ERROR:  cannot drop constraint view_base_table_pkey on table view_base_table because other objects depend on it
DETAIL:  view key_dependent_view depends on constraint view_base_table_pkey on table view_base_table
HINT:  Use DROP ... CASCADE to drop the dependent objects too.