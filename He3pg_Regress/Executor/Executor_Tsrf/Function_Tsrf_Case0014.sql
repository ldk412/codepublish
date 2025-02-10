-- @testpoint: Regress, Function, Tsrf
-- @owner: lijing3 
-- SRF 与虚拟表，预期成功
explain (verbose, costs off)
SELECT unnest(ARRAY[1, 2]) FROM few WHERE false;
SELECT unnest(ARRAY[1, 2]) FROM few WHERE false;