-- @testpoint: Regress, Function, Tablesample
-- @owner: zhangwenlin 
-- 假设表 person 存在且有数据
DROP TABLE  IF EXISTS person CASCADE ;
CREATE TABLE person (
                        name 		text,
                        age			int4,
                        location 	point
);
-- 使用 BERNOULLI 采样方法查询继承表 person，成功
explain (costs off)
  select count(*) from person tablesample bernoulli (100);

-- 执行查询，成功
select count(*) from person tablesample bernoulli (100);

-- 查询继承表 person 的总行数，成功
select count(*) from person;