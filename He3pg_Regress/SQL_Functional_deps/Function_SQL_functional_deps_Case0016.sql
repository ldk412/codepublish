-- @testpoint: Regress, Function, SQL_functional_deps, 测试基于视图的分组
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

-- step2: 创建视图 fdv1
CREATE TEMP VIEW fdv1 AS
SELECT id, keywords, title, body, created
FROM articles
GROUP BY id;
-- expect: 视图创建成功

-- step3: 清理临时表和视图
DROP VIEW IF EXISTS fdv1;
DROP TABLE IF EXISTS articles;
-- expect: 视图和表删除成功