// 회원명 선택 시 회원번호 자동입력
function fnC_nameChange() {
	document.sub2Form.c_no.value = document.sub2Form.c_name.value;
	document.sub2Form.class_name.options[0].selected = true;
	document.sub2Form.tuition.value = "";
}

// 강의명 선택 시 수강료 자동입력
function fnClass_nameChange() {
	var tuition = document.sub2Form.class_name.value;
	var c_no = document.sub2Form.c_no.value;

	if (c_no >= 20000) {
		document.sub2Form.tuition.value = tuition * 1000 * 0.5;
	} else {
		document.sub2Form.tuition.value = tuition * 1000;
	}
}

// 수강신청 입력화면 유효성 검사
function fnSub2FormCheck() {
	var resist_month = document.sub2Form.resist_month.value;
	var c_name = document.sub2Form.c_name.value;
	var class_area = document.sub2Form.class_area.value;
	var class_name = document.sub2Form.class_name.value;

	if (resist_month == "" || resist_month.trim().length == 0) {
		alert("수강월이 입력되지 않았습니다!");
		document.sub2Form.resist_month.value = "";
		document.sub2Form.resist_month.focus();
		return false;
	}
}

function fnSub1Delete(teacher_code) {
	if (confirm("정말 삭제하시겠습니까?")) {
		location.href = "sub1DeleteAction.jsp?teacher_code=" + teacher_code;
		alert("삭제되었습니다!");
	} else {
		alert(" 취소되었습니다!");
		return false;
	}

}