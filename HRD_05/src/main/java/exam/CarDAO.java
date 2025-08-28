package exam;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.text.DecimalFormat;
import java.util.ArrayList;
import java.util.List;

public class CarDAO {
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
			if(rs != null) rs.close();
			if(ps != null) ps.close();
			if(conn != null) conn.close();
		} catch (Exception e) {
			e.printStackTrace();
		}
	}

	public List<CarDTO> getCarList(){
		conn = getConn();
		String sql = "select * from tbl_car order by car_no asc";
		
		List<CarDTO> list = new ArrayList<CarDTO>();
		
		try {
			ps = conn.prepareStatement(sql);
			rs = ps.executeQuery();
			
			while(rs.next()) {
				CarDTO dto = new CarDTO();
				dto.setCar_no(rs.getString(1));
				dto.setCar_model(rs.getString(2));
				dto.setCar_company(rs.getString(3));
				dto.setCar_date(rs.getString(4));
				list.add(dto);
			}
		} catch (Exception e) {
			e.printStackTrace();
		}finally {
			dbClose();
		}
		return list;
	}
	
	public void insertDrive(DriveDTO dto) {
		conn = getConn();
		String sql = "insert into tbl_drive values(?,?,?,?,?,?)";
		
		try {
			ps = conn.prepareStatement(sql);
			ps.setString(1, dto.getDrv_date());
			ps.setString(2, dto.getCar_no());
			ps.setInt(3, dto.getDrv_start());
			ps.setInt(4, dto.getDrv_end());
			ps.setString(5, dto.getDept_code());
			ps.setInt(6, dto.getDrv_money());
			ps.executeQuery();
		} catch (Exception e) {
			e.printStackTrace();
		}finally {
			dbClose();
		}
	}

	public List<DriveDTO> getDriveList(){
		conn = getConn();
		String sql = "select drv.drv_date, drv.car_no, car.car_model, drv.drv_start, drv.drv_end, drv.dept_code, drv.drv_money "
				+ "from tbl_drive drv "
				+ "join tbl_car car on drv.car_no = car.car_no "
				+ "order by drv.car_no asc";
		List<DriveDTO> list = new ArrayList<DriveDTO>();
		
		try {
			ps = conn.prepareStatement(sql);
			rs = ps.executeQuery();
			
			while(rs.next()) {
				DriveDTO dto = new DriveDTO();
				dto.setDrv_date(rs.getString(1));
				dto.setCar_no(rs.getString(2));
				dto.setCar_model(rs.getString(3));				
				dto.setDrv_start(rs.getInt(4));
				dto.setDrv_end(rs.getInt(5));
				dto.setDept_code(rs.getString(6));
				dto.setDrv_money(rs.getInt(7));
				list.add(dto);
			}
			
		} catch (Exception e) {
			e.printStackTrace();
		}finally {
			dbClose();
		}
		
		return list;
	}

	public List<DeptDTO> getDeptTotalList() {
		conn = getConn();
		String sql = "select p.dept_code, p.dept_name, sum(d.drv_end - d.drv_start) as drv_total, sum(d.drv_money) as total_money "
				+ "from tbl_dept p join tbl_drive d on p.dept_code = d.dept_code "
				+ "group by p.dept_code, p.dept_name "
				+ "order by p.dept_code asc";
		List<DeptDTO> list = new ArrayList<DeptDTO>();
		
		try {
			ps = conn.prepareStatement(sql);
			rs = ps.executeQuery();
			
			while(rs.next()) {
				DeptDTO dto = new DeptDTO();
				
				dto.setDept_code(rs.getString(1));
				dto.setDept_name(rs.getString(2));
				dto.setDrv_total(rs.getInt(3));
				dto.setTotal_money(rs.getInt(4));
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
