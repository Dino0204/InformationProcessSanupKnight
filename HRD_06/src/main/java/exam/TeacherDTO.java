package exam;

import java.text.DecimalFormat;
import java.text.ParseException;
import java.text.SimpleDateFormat;
import java.util.Date;

public class TeacherDTO {
	private int class_price;
	private String teacher_code, teacher_name, class_name, resist_date;
	public int getClass_price() {
		return class_price;
	}
	public void setClass_price(int class_price) {
		this.class_price = class_price;
	}
	public String getTeacher_code() {
		return teacher_code;
	}
	public void setTeacher_code(String teacher_code) {
		this.teacher_code = teacher_code;
	}
	public String getTeacher_name() {
		return teacher_name;
	}
	public void setTeacher_name(String teacher_name) {
		this.teacher_name = teacher_name;
	}
	public String getClass_name() {
		return class_name;
	}
	public void setClass_name(String class_name) {
		this.class_name = class_name;
	}
	public String getResist_date() {
		return resist_date;
	}
	public void setResist_date(String resist_date) {
		this.resist_date = resist_date;
	}
	
	public String getFormattedClass_price() {
		return formattedClass_price(this.class_price);
	}
	
	private String formattedClass_price(int class_price) {
		DecimalFormat df = new DecimalFormat("###,###");
		return df.format(class_price);
	}
	
	public String getFormattedResist_date() {
		return formattedResist_date(this.resist_date);
	}
	
	private String formattedResist_date(String resist_date) {		
		String newDate = "";
		try {
			SimpleDateFormat df = new SimpleDateFormat("yyyyMMdd");
			Date date = df.parse(resist_date);
			
			SimpleDateFormat sdf = new SimpleDateFormat("yyyy년 MM월 dd일");
			newDate = sdf.format(date);
		} catch (ParseException e) {
			e.printStackTrace();
		}
		
		return newDate;
	}
	
	
}
