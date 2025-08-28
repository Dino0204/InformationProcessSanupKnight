package exam;

import java.text.DecimalFormat;
import java.text.ParseException;
import java.text.SimpleDateFormat;
import java.util.Date;

public class DriveDTO {
	private int drv_start, drv_end, drv_money;
	private String drv_date, car_no, dept_code, car_model;
	public int getDrv_start() {
		return drv_start;
	}
	public void setDrv_start(int drv_start) {
		this.drv_start = drv_start;
	}
	public String getCar_model() {
		return car_model;
	}
	public void setCar_model(String car_model) {
		this.car_model = car_model;
	}
	public int getDrv_end() {
		return drv_end;
	}
	public void setDrv_end(int drv_end) {
		this.drv_end = drv_end;
	}
	public int getDrv_money() {
		return drv_money;
	}
	public void setDrv_money(int drv_money) {
		this.drv_money = drv_money;
	}
	public String getDrv_date() {
		return drv_date;
	}
	public void setDrv_date(String drv_date) {
		this.drv_date = drv_date;
	}
	public String getCar_no() {
		return car_no;
	}
	public void setCar_no(String car_no) {
		this.car_no = car_no;
	}
	public String getDept_code() {
		return dept_code;
	}
	public void setDept_code(String dept_code) {
		this.dept_code = dept_code;
	}
	
	public String getFormattedDrv_date() {
		return formattedDrv_date(this.drv_date);
	}
	
	public String getFormattedDrv_start() {
		return formattedDecimal(this.drv_start);
	}

	public String getFormattedDrv_end() {
		return formattedDecimal(this.drv_end);
	}
	
	public String getFormattedDrv_money() {
		return formattedDecimal(this.drv_money);
	}
	
	public String getFormattedDept_code() {
		return formattedDept_code(this.dept_code);
	}
	
	private String formattedDecimal(int number) {
		DecimalFormat df = new DecimalFormat("###,###");

		return df.format(number);
	}
	
	private String formattedDrv_date(String drv_date) {
		SimpleDateFormat df = new SimpleDateFormat("yyyyMMdd");
		SimpleDateFormat sdf = new SimpleDateFormat("yyyy년 MM월 dd일");

		Date formatDate = null;
		
		try {
			formatDate = df.parse(drv_date);
		} catch (ParseException e) {
			e.printStackTrace();
		}
		
		
		return sdf.format(formatDate);
	}
	
	private String formattedDept_code(String dept_code) {
		String[] dept_codes = {"영업부", "총무부", "구매부" ,"개발부"};
			
		return dept_codes[Integer.parseInt(dept_code) / 10 - 1];
	}
	

	
}
