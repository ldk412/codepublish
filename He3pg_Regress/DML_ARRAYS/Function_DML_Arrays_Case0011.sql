-- @testpoint: Regress, Function, DML_Arrays
-- @owner: wuxiaofeng 
-- 创建临时表
CREATE TEMP TABLE arrtest1 (i int[], t text[]);
INSERT INTO arrtest1 VALUES(array[1,2,null,4], array['one','two',null,'four']);

-- 测试数组扩展
SELECT * FROM arrtest1;
UPDATE arrtest1 SET i[2] = 22, t[2] = 'twenty-two';
SELECT * FROM arrtest1;
UPDATE arrtest1 SET i[5] = 5, t[5] = 'five';
SELECT * FROM arrtest1;
UPDATE arrtest1 SET i[8] = 8, t[8] = 'eight';
SELECT * FROM arrtest1;
UPDATE arrtest1 SET i[0] = 0, t[0] = 'zero';
SELECT * FROM arrtest1;
UPDATE arrtest1 SET i[-3] = -3, t[-3] = 'minus-three';
SELECT * FROM arrtest1;
UPDATE arrtest1 SET i[0:2] = array[10,11,12], t[0:2] = array['ten','eleven','twelve'];
SELECT * FROM arrtest1;
UPDATE arrtest1 SET i[8:10] = array[18,null,20], t[8:10] = array['p18',null,'p20'];
SELECT * FROM arrtest1;
UPDATE arrtest1 SET i[11:12] = array[null,22], t[11:12] = array[null,'p22'];
SELECT * FROM arrtest1;
UPDATE arrtest1 SET i[15:16] = array[null,26], t[15:16] = array[null,'p26'];
SELECT * FROM arrtest1;
UPDATE arrtest1 SET i[-5:-3] = array[-15,-14,-13], t[-5:-3] = array['m15','m14','m13'];
SELECT * FROM arrtest1;
UPDATE arrtest1 SET i[-7:-6] = array[-17,null], t[-7:-6] = array['m17',null];
SELECT * FROM arrtest1;
UPDATE arrtest1 SET i[-12:-10] = array[-22,null,-20], t[-12:-10] = array['m22',null,'m20'];
SELECT * FROM arrtest1;

-- 清理环境
DROP TABLE arrtest1;