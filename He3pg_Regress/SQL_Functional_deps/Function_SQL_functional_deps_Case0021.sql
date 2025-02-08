-- @testpoint: Regress, Function, SQL_functional_deps, 测试基于视图的嵌套查询（子查询）
-- @owner: sunhuiying 
-- step1: 创建临时表 articles
CREATE TEMP TABLE articles (
    id int CONSTRAINT articles_pkey PRIMARY KEY,
    keywords text,
    title text UNIQUE NOT NULL,
    body text UNIQUE,
    created date
);
-- expect: 表创建成功

-- step2: 创建视图 fdv4
CREATE TEMP VIEW fdv4 AS
SELECT * FROM articles WHERE title IN (SELECT title FROM articles GROUP BY id);
-- expect: 视图创建成功

-- step3: 尝试删除主键约束
ALTER TABLE articles DROP CONSTRAINT articles_pkey RESTRICT;
-- expect: 删除失败，报错：cannot drop constraint articles_pkey on table articles because other objects depend on it

-- step4: 删除视图
DROP VIEW IF EXISTS fdv4;
-- expect: 视图删除成功

-- step5: 清理临时表
DROP TABLE IF EXISTS articles;
-- expect: 表删除成功