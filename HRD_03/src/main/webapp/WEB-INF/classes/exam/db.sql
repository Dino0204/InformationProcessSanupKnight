CREATE TABLE tbl_teacher_202201(
	teacher_code char(3),
	teacher_name varchar2(15),
	class_name varchar2(20),
	class_price number(8),
	teacher_resist_date varchar2(8),
	primary key(teacher_code)
);

INSERT INTO tbl_teacher_202201 VALUES('100', '이초급', '초급반', 100000, '20220101');
INSERT INTO tbl_teacher_202201 VALUES('200', '김중급', '중급반', 200000, '20220102');
INSERT INTO tbl_teacher_202201 VALUES('300', '박고급', '고급반', 300000, '20220103');
INSERT INTO tbl_teacher_202201 VALUES('400', '정심화', '심화반', 400000, '20220104');

COMMIT;

SELECT * FROM tbl_teacher_202201