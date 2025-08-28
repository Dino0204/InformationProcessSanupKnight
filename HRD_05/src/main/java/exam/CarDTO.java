package exam;

import java.text.ParseException;
import java.text.SimpleDateFormat;
import java.util.Date;

public class CarDTO {
	private String car_no, car_model, car_company, car_date;

	public String getCar_no() {
		return car_no;
	}

	public void setCar_no(String car_no) {
		this.car_no = car_no;
	}

	public String getCar_model() {
		return car_model;
	}

	public void setCar_model(String car_model) {
		this.car_model = car_model;
	}

	public String getCar_company() {
		return car_company;
	}

	public void setCar_company(String car_company) {
		this.car_company = car_company;
	}

	public String getCar_date() {
		return car_date;
	}

	public void setCar_date(String car_date) {
		this.car_date = car_date;
	}
	
	public String getFormattedCar_date() {
		return formattedCar_date(this.car_date);
	}
	
	private String formattedCar_date(String car_date) {
		SimpleDateFormat df = new SimpleDateFormat("yyyyMMdd");
		SimpleDateFormat sdf = new SimpleDateFormat("yyyy년 MM월 dd일");

		Date formatDate = null;
		
		try {
			formatDate = df.parse(car_date);
		} catch (ParseException e) {
			e.printStackTrace();
		}
		
		
		return sdf.format(formatDate);
	}
	
}
