select id, concat(f_name, ' ', l_name) as full__name, dept from employees

select id, concat_ws(' ', f_name, l_name) as full__name, dept from employees

select substr(f_name, 1,3) from employees

select replace ('Hello World!', 'Hello', 'Hey') -- replace ('str', 'target word in str', 'new word')