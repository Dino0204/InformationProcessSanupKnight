package exam;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

public class TeacherDAO {
	Connection conn;
	PreparedStatement ps;
	ResultSet rs;

	public Connection getConn() {
		try {
			Class.forName("oracle.jdbc.OracleDriver");
			conn = DriverManager.getConnection("jdbc:oracle:thin:@//localhost:1521/xe", "system", "1234");
		} catch (Exception e) {
			e.printStackTrace();
		}
		return conn;
	}

	public void dbClose() {
		try {
			if (rs != null)
				rs.close();
			if (ps != null)
				ps.close();
			if (conn != null)
				conn.close();
		} catch (Exception e) {
			e.printStackTrace();
		}
	}

	public List<TeacherDTO> getTeacherList() {
		conn = getConn();
		String sql = "select * from tbl_teacher_202201 order by teacher_code asc";
		List<TeacherDTO> list = new ArrayList<TeacherDTO>();
		
		try {
			ps = conn.prepareStatement(sql);
			rs = ps.executeQuery();
			
			while(rs.next()) {
				TeacherDTO dto = new TeacherDTO();
				
				dto.setTeacher_code(rs.getString(1));
				dto.setTeacher_name(rs.getString(2));
				dto.setClass_name(rs.getString(3));
				dto.setClass_price(rs.getInt(4));
				dto.setResist_date(rs.getString(5));
				
				list.add(dto);
			}
			
		} catch (Exception e) {
			e.printStackTrace();
		} finally {
			dbClose();
		}
		
		return list;
	}

	public void insertClass(ClassDTO dto) {
		conn = getConn();
		String sql = "insert into tbl_class_202201 values(?, ?, ?, ?,?)";
		
		try {
			ps = conn.prepareStatement(sql);
			ps.setString(1, dto.getResist_month());
			ps.setString(2, dto.getC_no());
			ps.setString(3, dto.getClass_area());
			ps.setInt(4, dto.getTuition());
			ps.setString(5,dto.getTeacher_code() );
			ps.executeQuery();
		} catch (Exception e) {
			e.printStackTrace();
		}finally {
			dbClose();
		}
	}


}
