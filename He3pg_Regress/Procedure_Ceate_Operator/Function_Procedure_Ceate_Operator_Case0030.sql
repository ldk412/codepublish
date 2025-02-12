-- @testpoint: Regress, Function, Procedure_Ceate_Operator
-- @owner: zhongshikang 
-- 测试无效的标识符
CREATE OPERATOR ===
(
	"Leftarg" = box,
	"Rightarg" = box,
	"Procedure" = area_equal_function,
	"Commutator" = ===,
	"Negator" = !==,
	"Restrict" = area_restriction_function,
	"Join" = area_join_function,
	"Hashes",
	"Merges"
);
-- 预期结果：失败，提示 operator attribute "Leftarg" not recognized
--           operator attribute "Rightarg" not recognized
--           operator attribute "Procedure" not recognized
--           operator attribute "Commutator" not recognized
--           operator attribute "Negator" not recognized
--           operator attribute "Restrict" not recognized
--           operator attribute "Join" not recognized
--           operator attribute "Hashes" not recognized
--           operator attribute "Merges" not recognized
--           operator function must be specified