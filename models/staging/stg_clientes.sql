-- create or replace function data_pattern_pt_br(data_transform varchar)
-- returns varchar
-- language plpgsql
-- as $$
-- begin
-- 	return to_char(
-- 		case
--             when data_transform  ~ '^\d{4}-\d{2}-\d{2}$'
--                 then to_date(data_transform , 'YYYY-MM-DD')

--             when data_transform  ~ '^\d{2}/\d{2}/\d{4}$'
--                 then to_date(data_transform , 'DD/MM/YYYY')

--             when data_transform  ~ '^\d{4}/\d{2}/\d{2}$'
--                 then to_date(data_transform , 'YYYY/MM/DD')
--         end,
--         'DD/MM/YYYY'
--     );
-- end;	
-- $$

select
    c.id_cliente,
    trim(c.nome_completo) as nome_completo,
    case
        when trim(c.email) = '' then null 
        else lower(trim(c.email))
    end as email,
    {{ data_pattern_pt_br('c.data_cadastro') }} as data_formatada,
    trim(c.cidade) as cidade,
    upper(trim(c.estado)) as estado,
    case
        when c.email is null or trim(c.email) = '' then 1
        else 0
    end as fl_email_null
from {{ source('raw', 'clientes') }} as c