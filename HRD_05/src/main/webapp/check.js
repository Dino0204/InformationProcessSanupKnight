function sub2FormValid (){
	var drv_date = document.sub2Form.drv_date;
	var car_no = document.sub2Form.car_no;
	var drv_start = document.sub2Form.drv_start;
	var drv_end = document.sub2Form.drv_end;
	var dept_code = document.sub2Form.dept_code;
	var drv_money = document.sub2Form.drv_money;
		
	if(drv_date.value.length == 0){
		alert("주행일자가 입력되지 않았습니다!");
		drv_date.focus();
		event.preventDefault();
		return false;
	}
	if(car_no.value.length == 0){
		alert("차량번호가 입력되지 않았습니다!");
		car_no.focus();
		event.preventDefault();
		return false;
	}
	if(drv_start.value.length == 0){
		alert("출발Km가 입력되지 않았습니다!");
		drv_start.focus();
		event.preventDefault();
		return false;
	}
	if(drv_end.value.length == 0){
		alert("도착km가 입력되지 않았습니다!");
		drv_end.focus();
		event.preventDefault();
		return false;
	}
	if(dept_code.value.length == 0){
		alert("부서코드가 선택되지 않았습니다!");
		dept_code.focus();
		event.preventDefault();
		return false;
	}
	if(drv_money.value.length == 0){
		alert("주유금액이 입력되지 않았습니다!");
		drv_money.focus();
		event.preventDefault();	
		return false;
	}
	
	alert("주행내역이 정상적으로 등록되었습니다!");
}

function sub2FormReset(){
	document.getElementsByName("sub2Form")[0].reset();
	alert("정보를 지우고 처음부터 다시 입력합니다!");
}