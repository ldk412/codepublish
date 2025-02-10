-- @testpoint: Regress, Function, DDL_numeric_big
-- @owner:jiamin
-- 测试非整数次幂计算(底数小于1)，成功
WITH t(b, p, bc_result) AS (VALUES
(0.06933247, -20.342987, 379149253615977128356318.39406340),
(0.06933247, -19.342987, 26287354251852125772450.59436685),
(0.06933247, 20.342987, .000000000000000000000002637483762562946))
SELECT b, p, bc_result, b^p AS power, b^p - bc_result AS diff FROM t;