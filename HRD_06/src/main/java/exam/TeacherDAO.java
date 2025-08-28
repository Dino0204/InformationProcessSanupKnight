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

	public List<MemberDTO> getMemberInfoList() {
		conn = getConn();		
		String sql = 
				"select c.resist_month, m.c_no, m.c_name, t.class_name, c.class_area, c.tuition, m.grade "
				+ "from tbl_class_202201 c "
				+ "join tbl_teacher_202201 t on c.teacher_code = t.teacher_code "
				+ "join tbl_member_202201 m on c.c_no = m.c_no";
		List<MemberDTO> list = new ArrayList<MemberDTO>();
		
		try {
			ps = conn.prepareStatement(sql);
			rs = ps.executeQuery();
			
			while(rs.next()) {
				MemberDTO dto = new MemberDTO();
				
				dto.setResist_month(rs.getString(1));
				dto.setC_no(rs.getString(2));
				dto.setC_name(rs.getString(3));
				dto.setClass_name(rs.getString(4));
				dto.setClass_area(rs.getString(5));
				dto.setTuition(rs.getInt(6));
				dto.setGrade(rs.getString(7));

				list.add(dto);
			}
			
		} catch (Exception e) {
			e.printStackTrace();
		} finally {
			dbClose();
		}
		
		return list;
	}

	public List<NewTeacherDTO> getTeacherInfoList() {
		conn = getConn();
		String sql = "select t.teacher_code, t.class_name, t.teacher_name, sum(c.tuition) "
				+ "from tbl_teacher_202201 t "
				+ "join tbl_class_202201 c on c.teacher_code = t.teacher_code "
				+ "group by t.teacher_code, t.class_name, t.teacher_name "
				+ "order by t.teacher_code asc"; 
		
		List<NewTeacherDTO> list = new ArrayList();
		
		try {
			ps = conn.prepareStatement(sql);
			rs = ps.executeQuery();
			
			while(rs.next()) {
				NewTeacherDTO dto = new NewTeacherDTO();
				dto.setTeacher_code(rs.getString(1));
				dto.setClass_name(rs.getString(2));
				dto.setTeacher_name(rs.getString(3));
				dto.setTuition_total(rs.getInt(4));
				list.add(dto);
			}
			
			
		} catch (Exception e) {
			e.printStackTrace();
		}finally {
			dbClose();
		}
		return list;
	}
	
	
}
