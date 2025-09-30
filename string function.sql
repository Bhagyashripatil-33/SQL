select * from employees;

-- sting bulit function

select fisrtname ,char_length(firstname ) as no_of_chars from employees;

select fisrtname ,upper(firstname ) as no_of_chars from employees;

select fisrtname ,lower (firstname ) as no_of_chars from employees;

select fisrtname ,reverse(firstname ) as no_of_chars from employees;

-- concatenation 

select employeenumber, firstname, 
concat(firstname , 'reports to ',reportsto) as info from employees;

select employeenumber, firstname, 
concat(firstname , 'reports to ',reportsto) as info from employees;
