-- @testpoint: Regress, Function, Aggregates
-- @owner: zhangwenlin
-- 测试空表的布尔聚合，成功
SELECT
    BOOL_AND(b1)   AS "n",
    BOOL_OR(b3)    AS "n"
FROM bool_test;

-- 插入数据到 bool_test 表，成功
INSERT INTO bool_test (b1, b2, b3, b4) VALUES
                                           (TRUE, NULL, FALSE, NULL),
                                           (FALSE, TRUE, NULL, NULL),
                                           (NULL, TRUE, FALSE, NULL);
