function sub2FormName(){
	document.sub2Form.c_no.value = document.sub2Form.c_name.value
	
	if(document.sub2Form.c_name.value[0] == 2){	
		document.sub2Form.tuition.value = String(Number(document.sub2Form.class_name.value) / 2) 
	}else{
		document.sub2Form.tuition.value = document.sub2Form.class_name.value
	}
	document.sub2Form.teacher_code.value = String(Number(document.sub2Form.class_name.value) / 1000)
}

function sub2FormValid(){
	const resist_month = document.sub2Form.resist_month;
	const c_no = document.sub2Form.c_no;
	const class_area = document.sub2Form.class_area;
	const tuition = document.sub2Form.tuition;
	
	if(resist_month.value.trim().length == 0){
		alert("수강월이 입력되지 않았습니다.");
		resist_month.focus();
		event.preventDefault();
		return false;
	}
	if(c_no.value.trim().length == 0){
		alert("회원명이 입력되지 않았습니다.");
		c_no.focus();
		event.preventDefault();
		return false;
	}
	if(class_area.value.trim().length == 0){
		alert("강의장소가 선택되지 않았습니다 .");
		class_area.focus();
		event.preventDefault();
		return false;
	}
	if(tuition.value.trim().length == 0){
		alert("강의명이 선택되지 않았습니다.");
		tuition.focus();
		event.preventDefault();
		return false;
	}
	
	alert("수강신청이 정상적으로 완료되었습니다.");
}

function sub2FormReset(){
	alert("정보를 지우고 다시 입력합니다!")
	document.sub2Form.reset();
	event.preventDefault();
}