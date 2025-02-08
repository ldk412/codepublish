-- @testpoint: Regress, Function, SQL_functional_deps, 测试多表连接基于主键的分组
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

-- step2: 测试多表连接基于主键的分组
SELECT a.id, a.keywords, a.title, a.body, a.created
FROM articles AS a, articles_in_category AS aic
WHERE a.id = aic.article_id AND aic.category_id in (14,62,70,53,138)
GROUP BY a.id;
-- expect: 查询成功，返回结果为空

-- step3: 清理临时表
DROP TABLE IF EXISTS articles;
DROP TABLE IF EXISTS articles_in_category;
-- expect: 表删除成功