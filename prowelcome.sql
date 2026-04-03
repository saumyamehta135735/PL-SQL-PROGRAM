--procedure show message without parameter.

create or replace procedure show_msg
IS
begin
	dbms_output.put_line('this is first procedure');
	dbms_output.put_line('this procedure do not have any paramters');
end show_msg;
/