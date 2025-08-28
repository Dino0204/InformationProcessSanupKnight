// 회원정보 입력화면(sub1.jsp) 유효성 검사
function fnSub1FormCheck() {
	const foodcode = document.sub1Form.foodcode.value;
	const foodname = document.sub1Form.foodname.value;
	const company = document.sub1Form.company.value;
	const deadline = document.sub1Form.deadline.value;

	// Validation 문제 때문에 이런식으로 코드를 짬
	if (foodcode == "" || foodcode.trim().length == 0) {
		alert("식품 코드가 입력되지 않았습니다!")
		document.sub1Form.foodcode.focus()
		return false
	}
	else if (foodname == "" || foodname.trim().length == 0) {
		alert("식품명이 입력되지 않았습니다!")
		document.sub1Form.foodname.focus()
		return false
	}
	else if (company == "" || company.trim().length == 0) {
		alert("업체명이 입력되지 않았습니다!")
		document.sub1Form.company.focus()
		return false
	}
	else if (deadline == "" || deadline.trim().length == 0) {
		alert("소비기한이 입력되지 않았습니다!")
		document.sub1Form.deadline.focus()
		return false
	}
	else {
		alert("식품 정보가 등록 되었습니다!")
		document.sub1Form.submit()
	}

}
