--simple if
--first create result table insert record
set sserveroutput on
declare
	id number(3):=&id;
	p number(3);

begin
	select per into p from result where roll no=id;
	
if p >= 40
then
	dbms_output.put_line('pass');\
end if;

end;	
/