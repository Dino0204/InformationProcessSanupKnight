-- 식품 테이블 생성 | food_tbl
CREATE TABLE food_tbl(
	foodcode varchar2(5) not null,
	foodname varchar2(15),
	company varchar2(15),
	item varchar2(15),
	deadline number(5),
	primary key(foodcode)
);

COMMIT;

-- 식품 테이블 샘플 데이터
insert into food_tbl values('F0001', '만쥬', '미가푸드', '과자', 130);
insert into food_tbl values('F0002', '갈릭과자', '담양한과', '빵류', 120);
insert into food_tbl values('F0003', '자몽쥬스', '퀸즈푸드', '과채주스', 20);
insert into food_tbl values('F0004', '두부과자', '동심결', '과자', 30);
insert into food_tbl values('F0005', '화과자', '그린원푸드', '과자', 10);

COMMIT;