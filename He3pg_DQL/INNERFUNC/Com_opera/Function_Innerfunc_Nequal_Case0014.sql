-- @owner: yuchen
-- @testpoint: 比较操作符!=,入参为函数
-- 入参为函数
SELECT bit_length('world') != bit_length(right('helloworld',5));
SELECT bit_length(right('helloworld',5)) != bit_length(btrim('sring' , 'ing'));
SELECT lpad('hi', 5000, 'xyza') != lpad('hi', 5000, 'xyza');