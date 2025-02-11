-- @testpoint: Regress, Function, DML_create_type
-- @owner: xuhaixia 
-- 创建类型 case_int42，失败（非小写引用标识符）
-- 预期失败：类型属性 "Internallength" 不被识别
CREATE TYPE case_int42 (
	"Internallength" = 4,
	"Input" = int42_in,
	"Output" = int42_out,
	"Alignment" = int4,
	"Default" = 42,
	"Passedbyvalue"
);
WARNING:  type attribute "Internallength" not recognized
LINE 2:  "Internallength" = 4,
         ^
WARNING:  type attribute "Input" not recognized
LINE 3:  "Input" = int42_in,
         ^
WARNING:  type attribute "Output" not recognized
LINE 4:  "Output" = int42_out,
         ^
WARNING:  type attribute "Alignment" not recognized
LINE 5:  "Alignment" = int4,
         ^
WARNING:  type attribute "Default" not recognized
LINE 6:  "Default" = 42,
         ^
WARNING:  type attribute "Passedbyvalue" not recognized
LINE 7:  "Passedbyvalue"
         ^
ERROR:  type input function must be specified