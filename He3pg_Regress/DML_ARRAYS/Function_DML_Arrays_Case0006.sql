-- @testpoint: Regress, Function, DML_Arrays
-- @owner: wuxiaofeng 
-- 创建表
CREATE TABLE arrtest (
	a 			int2[],
	b 			int4[][][],
	c 			name[],
	d			text[][],
	e 			float8[],
	f			char(5)[],
	g			varchar(5)[]
);

-- 插入数据
INSERT INTO arrtest (a[1:5], b[1:1][1:2][1:2], c, d, f, g)
   VALUES ('{1,2,3,4,5}', '{{{0,0},{1,2}}}', '{}', '{}', '{}', '{}');

-- 更新数组数据
UPDATE arrtest SET a[1:2] = '{16,25}' WHERE NOT a = '{}'::_int2;

-- 删除数据
DELETE FROM arrtest WHERE a[2] IS NULL AND b IS NULL;

-- 验证更新和删除是否成功
SELECT * FROM arrtest;

-- 清理环境
DROP TABLE arrtest;