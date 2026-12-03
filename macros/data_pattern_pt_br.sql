{% macro data_pattern_pt_br(coluna) %}
    to_char(
        case
            when {{ coluna }} ~ '^\d{4}-\d{2}-\d{2}$'
                then to_date({{ coluna }}, 'YYYY-MM-DD')
            when {{ coluna }} ~ '^\d{2}/\d{2}/\d{4}$'
                then to_date({{ coluna }}, 'DD/MM/YYYY')
            when {{ coluna }} ~ '^\d{4}/\d{2}/\d{2}$'
                then to_date({{ coluna }}, 'YYYY/MM/DD')
            else null
        end,
        'DD/MM/YYYY'
    )
{% endmacro %}