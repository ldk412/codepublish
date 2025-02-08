-- @testpoint: Regress, Function, SQL_functional_deps, 测试基于视图的复合依赖关系
-- @owner: sunhuiying 
-- step1: 创建临时表 articles 和 articles_in_category
CREATE TEMP TABLE articles (
    id int CONSTRAINT articles_pkey PRIMARY KEY,
    keywords text,
    title text UNIQUE NOT NULL,
    body text UNIQUE,
    created date
);
CREATE TEMP TABLE articles_in_category (
    article_id int,
    category_id int,
    changed date,
    PRIMARY KEY (article_id, category_id)
);
-- expect: 表创建成功

-- step2: 创建视图 fdv2
CREATE TEMP VIEW fdv2 AS
SELECT a.id, a.keywords, a.title, aic.category_id, aic.changed
FROM articles AS a JOIN articles_in_category AS aic ON a.id = aic.article_id
WHERE aic.category_id in (14,62,70,53,138)
GROUP BY a.id, aic.category_id, aic.article_id;
-- expect: 视图创建成功

-- step3: 尝试删除主键约束
ALTER TABLE articles DROP CONSTRAINT articles_pkey RESTRICT;
-- expect: 删除失败，报错：cannot drop constraint articles_pkey on table articles because other objects depend on it

-- step4: 删除视图
DROP VIEW IF EXISTS fdv2;
-- expect: 视图删除成功

-- step5: 清理临时表
DROP TABLE IF EXISTS articles;
DROP TABLE IF EXISTS articles_in_category;
-- expect: 表删除成功