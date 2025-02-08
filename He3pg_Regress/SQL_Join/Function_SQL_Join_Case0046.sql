-- @testpoint: Regress, Function, SQL_Join, 复合类型索引测试
-- @owner: sunhuiying 
--step1: 创建复合类型和表；expect: 成功
CREATE TYPE mycomptype AS (id INT, v BIGINT);
CREATE TEMP TABLE tidv (idv mycomptype);
CREATE INDEX ON tidv (idv);

--step2: 查询计划；expect: 显示查询计划
EXPLAIN (COSTS OFF)
SELECT a.idv, b.idv FROM tidv a, tidv b WHERE a.idv = b.idv;

--step3: 清理临时表和复合类型；expect: 成功
DROP TABLE tidv;
DROP TYPE mycomptype;