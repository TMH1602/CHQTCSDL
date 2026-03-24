using Microsoft.AspNetCore.Mvc;
using Oracle.ManagedDataAccess.Client;
using System.Data;

namespace WebDangKy.Controllers;

public class KetQuaDangKy {
    public string MaSV { get; set; }
    public string HoTen { get; set; }
    public string MaLop { get; set; }
    public string TenMH { get; set; }
    public string NgayDK { get; set; }
    public int Thu { get; set; }
    public int TietBD { get; set; }
    public int SoTiet { get; set; }
    public string Phong { get; set; }
}

// Class chứa thông tin lớp học phần để đổ ra Dropdown
public class LopHocPhanOption {
    public string MaLop { get; set; }
    public string ThongTinLop { get; set; }
}

public class HomeController : Controller
{
    private readonly string _connStr;

    public HomeController(IConfiguration config)
    {
        _connStr = config.GetConnectionString("OracleDb");
    }

    // ============ PHẦN 1: ĐĂNG NHẬP & ĐĂNG XUẤT ============
    public IActionResult Login()
    {
        return View();
    }

    [HttpPost]
    public IActionResult XacNhanLogin(string maSV, string matKhau)
    {
        using (OracleConnection conn = new OracleConnection(_connStr))
        {
            conn.Open();
            string sql = "SELECT HoTen FROM SINHVIEN WHERE MaSV = :maSV AND MatKhau = :matKhau";
            using (OracleCommand cmd = new OracleCommand(sql, conn))
            {
                cmd.Parameters.Add("maSV", OracleDbType.Varchar2).Value = maSV;
                cmd.Parameters.Add("matKhau", OracleDbType.Varchar2).Value = matKhau;
                
                object result = cmd.ExecuteScalar(); // Lấy tên sinh viên
                if (result != null)
                {
                    // Đăng nhập thành công -> Lưu vào Session
                    HttpContext.Session.SetString("MaSV", maSV);
                    HttpContext.Session.SetString("HoTen", result.ToString());
                    return RedirectToAction("Index");
                }
            }
        }
        TempData["LoiLogin"] = "Sai mã sinh viên hoặc mật khẩu!";
        return RedirectToAction("Login");
    }

    public IActionResult Logout()
    {
        HttpContext.Session.Clear(); // Xóa phiên đăng nhập
        return RedirectToAction("Login");
    }


    // ============ PHẦN 2: TRANG CHỦ ĐĂNG KÝ MÔN ============
    public IActionResult Index()
    {
        // 1. Kiểm tra nếu chưa đăng nhập thì đuổi ra trang Login
        string maSV = HttpContext.Session.GetString("MaSV");
        if (string.IsNullOrEmpty(maSV)) return RedirectToAction("Login");

        ViewBag.TenSV = HttpContext.Session.GetString("HoTen");
        ViewBag.MaSV = maSV;

        // 2. Lấy danh sách Lớp học phần đổ vào Dropdown
        List<LopHocPhanOption> dsLop = new List<LopHocPhanOption>();
        List<KetQuaDangKy> dsDaDangKy = new List<KetQuaDangKy>();

        using (OracleConnection conn = new OracleConnection(_connStr))
        {
            conn.Open();
            // Lấy danh sách các lớp để chọn
           string sqlLop = "SELECT LHP.MaLop, MH.TenMH, LHP.SiSoHienTai, LHP.SiSoToiDa, LHP.LoaiLop FROM LOPHOCPHAN LHP JOIN MONHOC MH ON LHP.MaMH = MH.MaMH ORDER BY MH.MaMH, LHP.LoaiLop";
            using (OracleCommand cmd = new OracleCommand(sqlLop, conn))
            using (OracleDataReader reader = cmd.ExecuteReader())
            {
                while (reader.Read())
                {
                    dsLop.Add(new LopHocPhanOption {
                        MaLop = reader["MaLop"].ToString(),
                      ThongTinLop = $"[{reader["LoaiLop"]}] {reader["MaLop"]} - {reader["TenMH"]} ({reader["SiSoHienTai"]}/{reader["SiSoToiDa"]})"
                    });
                }
            }
            ViewBag.DanhSachLop = dsLop;

            // Lấy danh sách sinh viên đã đăng ký
// Sửa câu lệnh SQL (thêm Thu, Tiet_BD, So_Tiet, Phong)
string sqlDK = "SELECT MaSV, HoTen, MaLop, TenMH, TO_CHAR(NgayDK, 'DD/MM/YYYY HH24:MI') as NgayDK, Thu, Tiet_BD, So_Tiet, Phong FROM V_DSSV_DANGKY WHERE MaSV = :maSV ORDER BY NgayDK DESC";

using (OracleCommand cmdDK = new OracleCommand(sqlDK, conn))
{
    cmdDK.Parameters.Add("maSV", OracleDbType.Varchar2).Value = maSV;
    using (OracleDataReader readerDK = cmdDK.ExecuteReader())
    {
        while (readerDK.Read())
        {
            dsDaDangKy.Add(new KetQuaDangKy {
                MaSV = readerDK["MaSV"].ToString(),
                HoTen = readerDK["HoTen"].ToString(),
                MaLop = readerDK["MaLop"].ToString(),
                TenMH = readerDK["TenMH"].ToString(),
                NgayDK = readerDK["NgayDK"].ToString(),
                // Lấy thêm dữ liệu an toàn (đề phòng môn nào chưa xếp lịch thì trả về 0)
                Thu = readerDK["Thu"] != DBNull.Value ? Convert.ToInt32(readerDK["Thu"]) : 0,
                TietBD = readerDK["Tiet_BD"] != DBNull.Value ? Convert.ToInt32(readerDK["Tiet_BD"]) : 0,
                SoTiet = readerDK["So_Tiet"] != DBNull.Value ? Convert.ToInt32(readerDK["So_Tiet"]) : 0,
                Phong = readerDK["Phong"].ToString()
            });
        }
    }
}
            string sqlHocPhi = "SELECT FUNC_TINH_HOCPHI(:maSV) FROM DUAL";
            using (OracleCommand cmdHP = new OracleCommand(sqlHocPhi, conn))
            {
                cmdHP.Parameters.Add("maSV", OracleDbType.Varchar2).Value = maSV;
                object hpResult = cmdHP.ExecuteScalar();
                
                // Ép kiểu và định dạng tiền tệ VNĐ (VD: 3,400,000 VNĐ)
                decimal tongHocPhi = hpResult != DBNull.Value ? Convert.ToDecimal(hpResult) : 0;
                ViewBag.TongHocPhi = string.Format("{0:N0} VNĐ", tongHocPhi);
            }
        }
        return View(dsDaDangKy);
    }

    [HttpPost]
    public IActionResult XuLyDangKy(string maLop)
    {
        // Lấy Mã SV tự động từ Session, không cần nhập
        string maSV = HttpContext.Session.GetString("MaSV"); 
        return ThucThiProcedure("PKG_QUANLY_DK.SP_DANGKY", maSV, maLop);
    }

    [HttpPost]
    public IActionResult XuLyHuyMon(string maLop)
    {
        string maSV = HttpContext.Session.GetString("MaSV");
        return ThucThiProcedure("PKG_QUANLY_DK.SP_HUY_DANGKY", maSV, maLop);
    }

    private IActionResult ThucThiProcedure(string tenProcedure, string maSV, string maLop)
    {
        string thongBao = "";
        try
        {
            using (OracleConnection conn = new OracleConnection(_connStr))
            {
                conn.Open();
                using (OracleCommand cmd = new OracleCommand(tenProcedure, conn))
                {
                    cmd.CommandType = CommandType.StoredProcedure;
                    cmd.Parameters.Add("p_MaSV", OracleDbType.Varchar2).Value = maSV;
                    cmd.Parameters.Add("p_MaLop", OracleDbType.Varchar2).Value = maLop;
                    
                    OracleParameter outMsg = new OracleParameter("p_Msg", OracleDbType.NVarchar2, 200);
                    outMsg.Direction = ParameterDirection.Output;
                    cmd.Parameters.Add(outMsg);

                    cmd.ExecuteNonQuery();
                    thongBao = outMsg.Value.ToString();
                }
            }
        }
        catch (Exception ex) { thongBao = "Lỗi CSDL: " + ex.Message; }

        TempData["ThongBao"] = thongBao;
        return RedirectToAction("Index");
    }

public IActionResult SqlConsole()
    {
        // Trả về một bảng trống mặc định
        return View(new DataTable()); 
    }

    [HttpPost]
    public IActionResult RunSql(string query)
    {
        DataTable dt = new DataTable();
        string thongBao = "";
        
        if (string.IsNullOrWhiteSpace(query)) return View("SqlConsole", dt);

        try
        {
            using (OracleConnection conn = new OracleConnection(_connStr))
            {
                conn.Open();
                using (OracleCommand cmd = new OracleCommand(query, conn))
                {
                    // Nếu là lệnh SELECT thì lấy dữ liệu đổ vào bảng
                    if (query.Trim().StartsWith("SELECT", StringComparison.OrdinalIgnoreCase))
                    {
                        using (OracleDataReader reader = cmd.ExecuteReader())
                        {
                            dt.Load(reader); // Tự động đọc tất cả các cột và dòng
                        }
                        thongBao = $"Truy xuất thành công {dt.Rows.Count} dòng dữ liệu.";
                        ViewBag.Status = "success";
                    }
                    // Nếu là lệnh INSERT, UPDATE, DELETE...
                    else
                    {
                        int rowsAffected = cmd.ExecuteNonQuery();
                        thongBao = $"Thực thi thành công. {rowsAffected} dòng bị ảnh hưởng.";
                        ViewBag.Status = "success";
                    }
                }
            }
        }
        catch (Exception ex)
        {
            thongBao = "Lỗi Oracle: " + ex.Message;
            ViewBag.Status = "danger";
        }

        ViewBag.ThongBao = thongBao;
        ViewBag.Query = query; // Giữ lại câu lệnh cũ trên màn hình
        return View("SqlConsole", dt);
    }
}