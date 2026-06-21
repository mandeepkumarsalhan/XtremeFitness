create table xtreme_registration(s_id int not null primary key, cus_nam varchar(30),address varchar(70), mob varchar(30), doj date, running_plan varchar(15),amount int, nxt_due date, couch_desc varchar(90));

select * from xtreme_registration;

insert into xtreme_registration values(1,'Guru','Lambra Jalandhar', 7855778, (to_date('31/05/2016','dd/MM/yyyy')),' 1 month', 600, (to_date('30/06/2016','dd/MM/yyyy')),'hiii');


create sequence xtreme_sid
minvalue 1
start with 1
increment by 1;


select sum(amount) from xtreme_registration where doj between '01-JUN-2016' and '10-JUN-2016';

create table achievers_userpwd(id int not null unique,username varchar(50),mob int, user_id varchar(40), password varchar(50));	
    
	create sequence admin_serialid
	minvalue 1
    start with 1 
   increment by 1

   cache 20;	
   
   select * from xtreme_registration where nxt_due = trunc(sysdate+3);