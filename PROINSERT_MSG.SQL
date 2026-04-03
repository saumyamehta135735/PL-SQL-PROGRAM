--procedure to insert data
	create or replace procedure PROINSERT
	(gid IN number, gnm IN char, phno IN number, mail IN char)
IS
begin
	insert into guest values(gid,gnm,phno,mail);
commit;
end PROINSERT;
/