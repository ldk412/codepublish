-- @testpoint: Regress, Function, SQL_functional_deps, 测试基于非主键、非唯一列的分组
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

-- step2: 测试基于非主键、非唯一列的分组
SELECT id, keywords, title, body, created
FROM articles
GROUP BY keywords;
-- expect: 查询失败，报错：column "articles.id" must appear in the GROUP BY clause or be used in an aggregate function

-- step3: 清理临时表
DROP TABLE IF EXISTS articles;
-- expect: 表删除成功