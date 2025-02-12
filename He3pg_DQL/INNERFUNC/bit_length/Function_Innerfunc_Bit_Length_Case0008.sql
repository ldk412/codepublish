-- @owner: fanfada
-- @testpoint: 浮点型参数，包含正负数，合理报错
select bit_length(1.4503);

select bit_length(0.32001);

select bit_length(-0.32);