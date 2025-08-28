package exam;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

public class MemberDAO {
	private Connection conn;
	private PreparedStatement ps;
	private ResultSet rs;
	
	public Connection getConn() {
		try {
			Class.forName("oracle.jdbc.OracleDriver");
			conn = DriverManager.getConnection("jdbc:oracle:thin:@//localhost:1521/xe", "system",  "1234");
			
		}catch(Exception e){
			e.printStackTrace();
		}
		return conn;
	}
	
	public void dbClose() {
		try {
			if(rs != null) rs.close();
			if(ps != null) ps.close();
			if(conn != null) conn.close();
			
		} catch (Exception e) {
			e.printStackTrace();
		}
	}
	
	public List<MemberDTO> getLectureList() {
		conn = getConn();
		String sql = "select * from tbl_course_202301 order by c_id asc";
		List<MemberDTO> list = new ArrayList<MemberDTO>();
		
		try {
			ps = conn.prepareStatement(sql);
			rs = ps.executeQuery();
			
			while(rs.next()) {
				MemberDTO dto = new MemberDTO();
				dto.setC_id(rs.getString("c_id"));
				dto.setC_name(rs.getString("c_name"));
				dto.setCredit(rs.getInt("credit"));

				String lecturer = rs.getString("l_id");
				if(lecturer.contentEquals("1")) lecturer = "김교수";
				else if(lecturer.contentEquals("2")) lecturer = "이교수";
				else if(lecturer.contentEquals("3")) lecturer = "박교수";
				else if(lecturer.contentEquals("4")) lecturer = "우교수";
				else if(lecturer.contentEquals("5")) lecturer = "최교수";
				else if(lecturer.contentEquals("6")) lecturer = "임교수";
				dto.setL_id(lecturer);
				
				dto.setWeek(rs.getInt("week"));
				dto.setStart_hour(rs.getInt("start_hour"));
				dto.setEnd_hour(rs.getInt("end_hour"));
				
				list.add(dto);
			}
			
		} catch(Exception e){
			e.printStackTrace();
		}finally {
			dbClose();
		}
		return list;
	}

	public void deleteLecture(String c_id) {
		conn = getConn();
		String sql = "delete from tbl_course_202301 where c_id = ?";
		
		try {
			ps = conn.prepareStatement(sql);
			ps.setString(1, c_id);
			rs = ps.executeQuery();
			
		} catch (Exception e) {
			e.printStackTrace();
			System.out.println("delete error");
		}finally {
			dbClose();
		}
	}

	public MemberDTO getLecture(String c_id) {
		conn = getConn();
		String sql = "select * from tbl_course_202301 where c_id = ?";
		MemberDTO lecture = new MemberDTO();
		
		try {
			ps = conn.prepareStatement(sql);
			ps.setString(1, c_id);
			rs = ps.executeQuery();
			
			if(rs.next()) {
				
				MemberDTO dto = new MemberDTO();
				dto.setC_id(rs.getString("c_id"));
				dto.setC_name(rs.getString("c_name"));
				dto.setCredit(rs.getInt("credit"));
				dto.setL_id( rs.getString("l_id"));
				dto.setWeek(rs.getInt("week"));
				dto.setStart_hour(rs.getInt("start_hour"));
				dto.setEnd_hour(rs.getInt("end_hour"));
				
				lecture = dto;
			}
			
		} catch(Exception e){
			e.printStackTrace();
		}finally {
			dbClose();
		}
		return lecture;
	}
	
	public void updateLecture(MemberDTO dto) {
		conn = getConn();
		String sql = "update tbl_course_202301 set "
		+ "c_name = ?,"
		+ "credit = ?,"
		+ "l_id = ?,"
		+ "week = ?,"
		+ "start_hour = ?,"
		+ "end_hour = ?"
		+"where c_id = ?";
		
		try {
			ps = conn.prepareStatement(sql);
			ps.setString(1, dto.getC_name());
			ps.setInt(2, dto.getCredit());
			ps.setString(3, dto.getL_id());
			ps.setInt(4, dto.getWeek());
			ps.setInt(5, dto.getStart_hour());
			ps.setInt(6, dto.getEnd_hour());
			ps.setString(7, dto.getC_id());
			int rs = ps.executeUpdate();
		} catch (Exception e) {
			e.printStackTrace();
			System.out.println("update error");
		}finally {
			dbClose();
		}
	}

	public void insertLecture(MemberDTO dto) {
		conn = getConn();
	    String sql = "insert into tbl_course_202301 (c_id, c_name, credit, l_id, week, start_hour, end_hour) values(?,?,?,?,?,?,?) ";
		
		try {
			ps = conn.prepareStatement(sql);
			ps.setString(1, dto.getC_id());
			ps.setString(2, dto.getC_name());
			ps.setInt(3, dto.getCredit());
			ps.setString(4, dto.getL_id());
			ps.setInt(5, dto.getWeek());
			ps.setInt(6, dto.getStart_hour());
			ps.setInt(7, dto.getEnd_hour());
			int rs = ps.executeUpdate();
		} catch (Exception e) {
			e.printStackTrace();
			System.out.println("insert error");
		}finally {
			dbClose();
		}
	}
}
