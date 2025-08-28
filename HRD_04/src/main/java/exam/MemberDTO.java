package exam;

import java.lang.reflect.Array;
import java.time.LocalTime;
import java.time.format.DateTimeFormatter;

public class MemberDTO {
	public String c_id, c_name, l_id;
	public int credit, week, start_hour, end_hour;
	public String getC_id() {
		return c_id;
	}
	public void setC_id(String c_id) {
		this.c_id = c_id;
	}
	public String getC_name() {
		return c_name;
	}
	public void setC_name(String c_name) {
		this.c_name = c_name;
	}
	public String getL_id() {
		return l_id;
	}
	public void setL_id(String l_id) {
		this.l_id = l_id;
	}
	public int getCredit() {
		return credit;
	}
	public void setCredit(int credit) {
		this.credit = credit;
	}
	public int getWeek() {
		return week;
	}
	public void setWeek(int week) {
		this.week = week;
	}
	public int getStart_hour() {
		return start_hour;
	}
	public void setStart_hour(int start_hour) {
		this.start_hour = start_hour;
	}
	public int getEnd_hour() {
		return end_hour;
	}
	public void setEnd_hour(int end_hour) {
		this.end_hour = end_hour;
	}
	
    /**
     * 시작 시간을 "H시 m분" 형식의 문자열로 변환하여 반환합니다.
     */
    public String getFormattedStartHour() {
        return formatTime(this.start_hour);
    }

    /**
     * 종료 시간을 "H시 m분" 형식의 문자열로 변환하여 반환합니다.
     */
    public String getFormattedEndHour() {
        return formatTime(this.end_hour);
    }
    
    public String getFormattedWeek() {
    	return formatWeek(this.week);
    }

    // 시간 포맷팅을 처리하는 private 도우미 메소드
    private String formatTime(int timeValue) {
        if (timeValue == 0) return ""; // 값이 없을 경우 예외처리

        int hour = timeValue / 100;
        int minute = timeValue % 100;

        LocalTime time = LocalTime.of(hour, minute);
        DateTimeFormatter formatter = DateTimeFormatter.ofPattern("HH시 mm분");
        
        return time.format(formatter);
    }
    
    private String formatWeek(int week) {
        String[] days = {"월", "화", "수", "목", "금"};
        return days[week - 1] + "요일";
    }
	
}
