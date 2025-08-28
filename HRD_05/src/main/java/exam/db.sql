create table tbl_dept(
	dept_code char(2) primary key,
	dept_name varchar2(14),
	dept_offr varchar2(14)
);

insert into tbl_dept values('10', '영업부', '김영업');
insert into tbl_dept values('20', '총무부', '이총무');
insert into tbl_dept values('30', '구매부', '박구매');
insert into tbl_dept values('40', '개발부', '조개발');

create table tbl_car(
	car_no char(10) primary key,
	car_model varchar2(14),
	car_company varchar2(10),
	car_date char(8)
);

insert into tbl_car values('10가0001', '소나타', '현대', '20230101');
insert into tbl_car values('10가0002', 'K5', '기아', '20230102');
insert into tbl_car values('10가0003', 'SM5', '삼성', '20230103');
insert into tbl_car values('10가0004', '그랜저', '현대', '20230104');
insert into tbl_car values('10가0005', 'K5', '기아', '20230105');

create table tbl_drive(
	drv_date char(8),
	car_no char(10),
	drv_start number,
	drv_end number,
	dept_code char(2),
	drv_money number,
	primary key(drv_date, car_no)
);

insert into tbl_drive values('20230301', '10가0001', 10000, '10100', '10', 20000);
insert into tbl_drive values('20230301', '10가0002', 10000, '10150', '10', 30000);
insert into tbl_drive values('20230301', '10가0003', 10000, '10200', '20', 30000);
insert into tbl_drive values('20230301', '10가0004', 10000, '10250', '30', 40000);
insert into tbl_drive values('20230301', '10가0005', 10000, '10300', '40', 40000);

insert into tbl_drive values('20230302', '10가0001', 10100, '10300', '10', 25000);
insert into tbl_drive values('20230302', '10가0002', 10150, '10300', '10', 20000);
insert into tbl_drive values('20230302', '10가0003', 10200, '10400', '20', 35000);
insert into tbl_drive values('20230302', '10가0004', 10250, '10500', '20', 40000);
insert into tbl_drive values('20230302', '10가0005', 10300, '10600', '30', 50000);

commit;

drop table tbl_dept;
drop table tbl_car;
drop table tbl_drive;

commit;


