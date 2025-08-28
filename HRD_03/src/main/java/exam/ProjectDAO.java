package exam;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

public class ProjectDAO {
	private Connection conn;
	private PreparedStatement ps;
	private ResultSet rs;

	public Connection getConn() {
		String url = "jdbc:oracle:thin:@//localhost:1521/xe";
		String user = "system";
		String password = "1234";

		try {
			Class.forName("oracle.jdbc.OracleDriver");
			conn = DriverManager.getConnection(url, user, password);
			System.out.println("DB 접속 완료!");
		} catch (Exception e) {
			e.printStackTrace();
			System.out.println("getConn() Exception!!!");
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
			System.out.println("DB 접속 해제!");

		} catch (Exception e) {
			e.printStackTrace();
			System.out.println("dbClose() Exception!!!");
		}
	}

	public List<Sub1DTO> selectSub1() {
		conn = getConn();
		String sql = "SELECT * FROM tbl_teacher_202201 ORDER BY teacher_code ASC";
		List<Sub1DTO> list = new ArrayList<Sub1DTO>();

		try {
			ps = conn.prepareStatement(sql);
			rs = ps.executeQuery();

			while (rs.next()) {
				Sub1DTO dto = new Sub1DTO();
				dto.setTeacher_code(rs.getString(1));
				dto.setTeacher_name(rs.getString(2));
				dto.setClass_name(rs.getString(3));
				dto.setClass_price(rs.getInt(4));

				String teach_resist_date = rs.getString(5);
				String date = teach_resist_date.substring(0, 4) + "년";
				date += teach_resist_date.substring(4, 6) + "월";
				date += teach_resist_date.substring(6) + "일";
				dto.setTeacher_resist_date(date);

				list.add(dto);
			}

		} catch (Exception e) {
			e.printStackTrace();
			System.out.println("selectSub1() Exception!!!");
		} finally {
			dbClose();
		}

		return list;
	}

	public void deleteSub1(String teacher_code) {
		conn = getConn();
		String sql = "delete from tbl_teacher_202201 where teacher_code = ?";

		try {
			ps = conn.prepareStatement(sql);
			ps.setString(1, teacher_code);
			ps.executeUpdate();
		} catch (Exception e) {
			e.printStackTrace();
			System.out.println("deleteSub1() Exception!!!");
		} finally {
			dbClose();
		}
	}

}
