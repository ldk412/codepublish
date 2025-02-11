-- @testpoint: Regress, Function, Aggregates
-- @owner: zhangwenlin
-- 测试布尔聚合函数的逻辑状态转换，成功
SELECT
    -- boolean or transitions
    -- null because strict
    boolor_statefunc(NULL, NULL)  IS NULL AS "t",
    boolor_statefunc(TRUE, NULL)  IS NULL AS "t",
    boolor_statefunc(FALSE, NULL) IS NULL AS "t",
    boolor_statefunc(NULL, TRUE)  IS NULL AS "t",
    boolor_statefunc(NULL, FALSE) IS NULL AS "t",
    -- actual computations
    boolor_statefunc(TRUE, TRUE) AS "t",
    boolor_statefunc(TRUE, FALSE) AS "t",
    boolor_statefunc(FALSE, TRUE) AS "t",
    NOT boolor_statefunc(FALSE, FALSE) AS "t";

;