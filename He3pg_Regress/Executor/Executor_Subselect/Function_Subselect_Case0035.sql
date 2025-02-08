-- @testpoint: Regress, Function, Subselect
-- @owner: zhangwenlin

-- 创建临时表foo
DROP TABLE IF EXISTS bar;
CREATE TEMP TABLE foo (id integer);
-- 创建表bar
DROP TABLE IF EXISTS bar;
CREATE TEMP TABLE bar (id1 integer, id2 integer);

INSERT INTO foo VALUES (1);

INSERT INTO bar VALUES (1, 1);
INSERT INTO bar VALUES (2, 2);
INSERT INTO bar VALUES (3, 1);
-- 测试 IN-join 处理与子查询提升的交互，成功
SELECT * FROM foo WHERE id IN
                        (SELECT id2 FROM (SELECT id1, id2 FROM bar UNION
                                          SELECT id1, id2 FROM bar) AS s);



-- 清理测试数据
DROP TABLE IF EXISTS bar;
DROP TABLE IF EXISTS foo;
