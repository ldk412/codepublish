-- @testpoint: Regress, Function, UTILS_MISC_Sanity
-- @owner: wuxiaofeng 
-- 用例描述2：检查 pg_shdepend 表中的非法值
-- 预期结果：成功（查询结果应为空，即没有非法值）
SELECT *
FROM pg_shdepend AS d1
WHERE refclassid = 0 OR refobjid = 0 OR
      deptype NOT IN ('a', 'o', 'p', 'r') OR
      (deptype != 'p' AND (classid = 0 OR objid = 0)) OR
      (deptype = 'p' AND (dbid != 0 OR classid != 0 OR objid != 0 OR objsubid != 0));