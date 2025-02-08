-- @testpoint: Regress, Function, SQL_functional_deps, 测试基于视图的分组（分组失败）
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

-- step2: 创建视图 fdv1（分组失败）
CREATE TEMP VIEW fdv1 AS
SELECT id, keywords, title, body, created
FROM articles
GROUP BY body;
-- expect: 创建视图失败，报错：column "articles.id" must appear in the GROUP BY clause or be used in an aggregate function

-- step3: 清理临时表
DROP TABLE IF EXISTS articles;
-- expect: 表删除成功