--  @owner: Lidiankun
DROP TABLE IF EXISTS arrtest;
--创建了一个名为 arrtest 的表，该表包含了多个列，每个列的数据类型都是不同类型的数组。
CREATE TABLE IF NOT EXISTS arrtest(
                         a 			int2[],
                         b 			int4[][][],
                         c 			name[],
                         d			text[][],
                         e 			float8[],
                         f			char(5)[],
                         g			varchar(5)[]
);





