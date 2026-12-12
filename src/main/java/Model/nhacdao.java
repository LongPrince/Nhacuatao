package Model;

import java.sql.CallableStatement;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.Map;
import Util.ketnoi;

public class nhacdao {

	// 1. Lấy tất cả nhạc (Sắp xếp theo tên)
	public ArrayList<nhac> getnhac() throws Exception {
		ArrayList<nhac> ds = new ArrayList<>();
		String sql = "SELECT * FROM nhac ORDER BY tennhac ASC";

		try (Connection cn = ketnoi.getConnection();
				PreparedStatement cmd = cn.prepareStatement(sql);
				ResultSet rs = cmd.executeQuery()) {

			while (rs.next()) {
				ds.add(mapRowToNhac(rs));
			}
		}
		return ds;
	}

	// 2. Lấy nhạc theo loại (Hàm này phục vụ PlayController)
	public ArrayList<nhac> getNhacByLoai(long maloai) throws Exception {
		ArrayList<nhac> ds = new ArrayList<>();
		String sql = "SELECT * FROM nhac WHERE maloai = ? ORDER BY tennhac ASC";

		try (Connection cn = ketnoi.getConnection(); PreparedStatement cmd = cn.prepareStatement(sql)) {

			cmd.setLong(1, maloai);
			try (ResultSet rs = cmd.executeQuery()) {
				while (rs.next()) {
					ds.add(mapRowToNhac(rs));
				}
			}
		}
		return ds;
	}

	// 3. Lấy nhạc cho Player (Xử lý link VIP/Demo qua Stored Procedure)
	public nhac getNhacChoPlayer(long manhac, Long makh) throws Exception {
		nhac n = null;
		String sql = "{call Proc_GetLinkNhac(?, ?)}";

		try (Connection cn = ketnoi.getConnection(); CallableStatement cs = cn.prepareCall(sql)) {

			cs.setLong(1, manhac);
			if (makh == null) {
				cs.setNull(2, java.sql.Types.BIGINT);
			} else {
				cs.setLong(2, makh);
			}

			try (ResultSet rs = cs.executeQuery()) {
				if (rs.next()) {
					n = new nhac();
					n.setManhac(rs.getLong("manhac"));
					n.setTennhac(rs.getString("tennhac"));
					n.setNghesi(rs.getString("nghesi"));
					n.setAnh(rs.getString("anh"));
					// Link play được Procedure trả về dựa trên quyền VIP
					n.setMusic(rs.getString("link_play"));
				}
			}
		}
		return n;
	}

	// 4. Hàm bổ trợ: Map dữ liệu từ ResultSet vào Object nhac
	private nhac mapRowToNhac(ResultSet rs) throws Exception {
		nhac n = new nhac();
		n.setManhac(rs.getLong("manhac"));
		n.setTennhac(rs.getString("tennhac"));
		n.setMaloai(rs.getLong("maloai"));
		n.setAnh(rs.getString("anh"));
		n.setMusic(rs.getString("music"));
		n.setMusic_demo(rs.getString("music_demo"));
		n.setNghesi(rs.getString("nghesi"));
		n.setThoi_luong(rs.getInt("thoi_luong"));
		return n;
	}

	// 5. Thống kê số lượng bằng SQL Procedure (Dùng cho Admin -Nhạc )
	public Map<String, Integer> getThongKeTongQuan() throws Exception {
		Map<String, Integer> stats = new HashMap<>();
		String sql = "{call proc_ThongKeNhac}";

		try (Connection cn = ketnoi.getConnection();
				CallableStatement cs = cn.prepareCall(sql);
				ResultSet rs = cs.executeQuery()) {

			if (rs.next()) {
				// Lấy đúng tên cột đã đặt trong Procedure
				stats.put("tongSoNhac", rs.getInt("TongSoNhac"));
				stats.put("tongSoNgheSi", rs.getInt("TongSoNgheSi"));
				stats.put("tongSoTheLoai", rs.getInt("TongSoTheLoai"));
			}
		}
		return stats;
	}

	// 6. Lấy danh sách bài hát cho bảng quản trị (JOIN lấy tên loại)
	public ArrayList<nhac> getDSNhac() throws Exception {
		ArrayList<nhac> ds = new ArrayList<>();
		// Query có JOIN để hiển thị tên loại thay vì chỉ hiện ID
		String sql = "SELECT n.*, tl.tenloai FROM nhac n JOIN loai tl ON n.maloai = tl.maloai";

		try (Connection cn = ketnoi.getConnection();
				PreparedStatement cmd = cn.prepareStatement(sql);
				ResultSet rs = cmd.executeQuery()) {

			while (rs.next()) {
				ds.add(mapRowToNhac(rs));
			}
		}
		return ds;
	}

	// 7. Hàm Xóa Nhạc
	public int xoaNhac(long manhac) throws Exception {
		String sql = "DELETE FROM nhac WHERE manhac = ?";
		try (Connection cn = ketnoi.getConnection(); PreparedStatement cmd = cn.prepareStatement(sql)) {
			cmd.setLong(1, manhac);
			return cmd.executeUpdate();
		}
	}

	// 8. Hàm Sửa Nhạc (Cập nhật thông tin dựa trên manhac)
	public int suaNhac(long manhac, String tennhac, long maloai, String anh, String music, String music_demo,
			String nghesi, int thoi_luong) throws Exception {
		String sql = "UPDATE nhac SET tennhac=?, maloai=?, anh=?, music=?, "
				+ "music_demo=?, nghesi=?, thoi_luong=? WHERE manhac=?";
		try (Connection cn = ketnoi.getConnection(); PreparedStatement cmd = cn.prepareStatement(sql)) {
			cmd.setString(1, tennhac);
			cmd.setLong(2, maloai);
			cmd.setString(3, anh);
			cmd.setString(4, music);
			cmd.setString(5, music_demo);
			cmd.setString(6, nghesi);
			cmd.setInt(7, thoi_luong);
			cmd.setLong(8, manhac);
			return cmd.executeUpdate();
		}
	}

	// 9. Hàm lấy chi tiết 1 bài nhạc (Dùng để đổ dữ liệu vào form Sửa) ///***chú ý
	public nhac getByID(long manhac) throws Exception {
		String sql = "SELECT * FROM nhac WHERE manhac = ?";
		try (Connection cn = ketnoi.getConnection(); PreparedStatement cmd = cn.prepareStatement(sql)) {
			cmd.setLong(1, manhac);
			try (ResultSet rs = cmd.executeQuery()) {
				if (rs.next()) {
				
					return mapRowToNhac(rs);
				}
			}
		}
		return null;
	}

	// 10. Thêm nhạc
	public int themNhac(String tennhac, long maloai, String anh, String music, String music_demo, String nghesi,
			int thoi_luong) throws Exception {
		String sql = "INSERT INTO nhac (tennhac, maloai, anh, music, music_demo, nghesi, thoi_luong) "
				+ "VALUES (?, ?, ?, ?, ?, ?, ?)";
		try (Connection cn = ketnoi.getConnection(); PreparedStatement cmd = cn.prepareStatement(sql)) {
			cmd.setString(1, tennhac);
			cmd.setLong(2, maloai);
			cmd.setString(3, anh);
			cmd.setString(4, music);
			cmd.setString(5, music_demo);
			cmd.setString(6, nghesi);
			cmd.setInt(7, thoi_luong);
			return cmd.executeUpdate();
		}
	}
}