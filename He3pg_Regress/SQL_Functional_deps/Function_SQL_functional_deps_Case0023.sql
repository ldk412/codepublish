-- @testpoint: Regress, Function, SQL_functional_deps, 测试基于预处理查询的分组（删除主键后）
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

-- step2: 准备预处理查询
PREPARE foo AS
SELECT id, keywords, title, body, created
FROM articles
GROUP BY id;
-- expect: 预处理查询准备成功

-- step3: 执行预处理查询
EXECUTE foo;
-- expect: 查询成功，返回结果为空

-- step4: 删除主键约束
ALTER TABLE articles DROP CONSTRAINT articles_pkey RESTRICT;
-- expect: 删除失败，报错：cannot drop constraint articles_pkey on table articles because other objects depend on it

-- step5: 清理预处理查询
DEALLOCATE foo;
-- expect: 预处理查询清理成功

-- step6: 清理临时表
DROP TABLE IF EXISTS articles;
-- expect: 表删除成功