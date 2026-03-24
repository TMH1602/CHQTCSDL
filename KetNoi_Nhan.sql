--------------------------------------------------------
--  DDL for Table DANGKY
--------------------------------------------------------
CREATE TABLE "DANGKY" 
   (	"MASV" VARCHAR2(10 BYTE), 
	"MALOP" VARCHAR2(15 BYTE), 
	"NGAYDK" DATE DEFAULT SYSDATE
   ) SEGMENT CREATION IMMEDIATE 
  PCTFREE 10 PCTUSED 40 INITRANS 1 MAXTRANS 255 
 NOCOMPRESS LOGGING
  TABLESPACE "USERS" ;

--------------------------------------------------------
--  DDL for Table KHOA
--------------------------------------------------------
CREATE TABLE "KHOA" 
   (	"MAKHOA" VARCHAR2(10 BYTE), 
	"TENKHOA" NVARCHAR2(100)
   ) SEGMENT CREATION IMMEDIATE 
  PCTFREE 10 PCTUSED 40 INITRANS 1 MAXTRANS 255 
 NOCOMPRESS LOGGING
  TABLESPACE "USERS" ;

--------------------------------------------------------
--  DDL for Table LICH_SU_HE_THONG
--------------------------------------------------------
CREATE TABLE "LICH_SU_HE_THONG" 
   (	"LOGID" NUMBER GENERATED ALWAYS AS IDENTITY MINVALUE 1 MAXVALUE 9999999999999999999999999999 INCREMENT BY 1 START WITH 1 CACHE 20 NOORDER  NOCYCLE  NOKEEP  NOSCALE , 
	"MASV" VARCHAR2(10 BYTE), 
	"HANHDONG" NVARCHAR2(200), 
	"THOIGIAN" DATE DEFAULT SYSDATE
   ) SEGMENT CREATION IMMEDIATE 
  PCTFREE 10 PCTUSED 40 INITRANS 1 MAXTRANS 255 
 NOCOMPRESS LOGGING
  TABLESPACE "USERS" ;

--------------------------------------------------------
--  DDL for Table LOPHOCPHAN
--------------------------------------------------------
CREATE TABLE "LOPHOCPHAN" 
   (	"MALOP" VARCHAR2(15 BYTE), 
	"MAMH" VARCHAR2(10 BYTE), 
	"SISOTOIDA" NUMBER(3,0), 
	"SISOHIENTAI" NUMBER(3,0) DEFAULT 0, 
	"LOAILOP" VARCHAR2(2 BYTE) DEFAULT 'LT', 
	"MALOPGOC" VARCHAR2(15 BYTE)
   ) SEGMENT CREATION IMMEDIATE 
  PCTFREE 10 PCTUSED 40 INITRANS 1 MAXTRANS 255 
 NOCOMPRESS LOGGING
  TABLESPACE "USERS" ;

--------------------------------------------------------
--  DDL for Table MONHOC
--------------------------------------------------------
CREATE TABLE "MONHOC" 
   (	"MAMH" VARCHAR2(10 BYTE), 
	"TENMH" NVARCHAR2(100), 
	"SOTINCHI" NUMBER(1,0)
   ) SEGMENT CREATION IMMEDIATE 
  PCTFREE 10 PCTUSED 40 INITRANS 1 MAXTRANS 255 
 NOCOMPRESS LOGGING
  TABLESPACE "USERS" ;

--------------------------------------------------------
--  DDL for Table SINHVIEN
--------------------------------------------------------
CREATE TABLE "SINHVIEN" 
   (	"MASV" VARCHAR2(10 BYTE), 
	"HOTEN" NVARCHAR2(50), 
	"MAKHOA" VARCHAR2(10 BYTE), 
	"MATKHAU" VARCHAR2(50 BYTE) DEFAULT '123456'
   ) SEGMENT CREATION IMMEDIATE 
  PCTFREE 10 PCTUSED 40 INITRANS 1 MAXTRANS 255 
 NOCOMPRESS LOGGING
  TABLESPACE "USERS" ;

--------------------------------------------------------
--  DDL for View V_DSSV_DANGKY
--------------------------------------------------------
CREATE OR REPLACE FORCE NONEDITIONABLE VIEW "V_DSSV_DANGKY" ("MASV", "HOTEN", "MALOP", "TENMH", "SOTINCHI", "NGAYDK") AS 
  SELECT 
    SV.MaSV, 
    SV.HoTen, 
    LHP.MaLop, 
    MH.TenMH, 
    MH.SoTinChi, 
    DK.NgayDK
FROM DANGKY DK 
JOIN SINHVIEN SV ON DK.MaSV = SV.MaSV
JOIN LOPHOCPHAN LHP ON DK.MaLop = LHP.MaLop 
JOIN MONHOC MH ON LHP.MaMH = MH.MaMH;

--------------------------------------------------------
-- DML (INSERT DATA)
--------------------------------------------------------
SET DEFINE OFF;
Insert into DANGKY (MASV,MALOP,NGAYDK) values ('114321','LHP_KTPM_01',to_date('20/03/2026','DD/MM/YYYY'));
Insert into DANGKY (MASV,MALOP,NGAYDK) values ('114321','LHP_KTPM_01_TH1',to_date('20/03/2026','DD/MM/YYYY'));

Insert into KHOA (MAKHOA,TENKHOA) values ('CNTT','Công nghệ thông tin');

Insert into LICH_SU_HE_THONG (MASV,HANHDONG,THOIGIAN) values ('114322','ĐĂNG KÝ môn học phần: LHP_KTPM_01',to_date('20/03/2026','DD/MM/YYYY'));
Insert into LICH_SU_HE_THONG (MASV,HANHDONG,THOIGIAN) values ('114322','HỦY môn học phần: LHP_KTPM_01',to_date('20/03/2026','DD/MM/YYYY'));
Insert into LICH_SU_HE_THONG (MASV,HANHDONG,THOIGIAN) values ('114321','ĐĂNG KÝ môn học phần: LHP_KTPM_01_TH1',to_date('20/03/2026','DD/MM/YYYY'));
Insert into LICH_SU_HE_THONG (MASV,HANHDONG,THOIGIAN) values ('114321','HỦY môn học phần: LHP_CSDL_01',to_date('20/03/2026','DD/MM/YYYY'));

Insert into LOPHOCPHAN (MALOP,MAMH,SISOTOIDA,SISOHIENTAI,LOAILOP,MALOPGOC) values ('LHP_CSDL_01','IT001',2,1,'LT',null);
Insert into LOPHOCPHAN (MALOP,MAMH,SISOTOIDA,SISOHIENTAI,LOAILOP,MALOPGOC) values ('LHP_KTPM_01','IT002',40,1,'LT',null);
Insert into LOPHOCPHAN (MALOP,MAMH,SISOTOIDA,SISOHIENTAI,LOAILOP,MALOPGOC) values ('LHP_CSDL_01_TH1','IT001',20,0,'TH','LHP_CSDL_01');
Insert into LOPHOCPHAN (MALOP,MAMH,SISOTOIDA,SISOHIENTAI,LOAILOP,MALOPGOC) values ('LHP_CSDL_01_TH2','IT001',20,0,'TH','LHP_CSDL_01');
Insert into LOPHOCPHAN (MALOP,MAMH,SISOTOIDA,SISOHIENTAI,LOAILOP,MALOPGOC) values ('LHP_KTPM_01_TH1','IT002',20,1,'TH','LHP_KTPM_01');
Insert into LOPHOCPHAN (MALOP,MAMH,SISOTOIDA,SISOHIENTAI,LOAILOP,MALOPGOC) values ('1221064_LT01','1221064',60,25,'LT',null);
Insert into LOPHOCPHAN (MALOP,MAMH,SISOTOIDA,SISOHIENTAI,LOAILOP,MALOPGOC) values ('1221064_T11','1221064',30,15,'TH','1221064_LT01');

Insert into MONHOC (MAMH,TENMH,SOTINCHI) values ('IT001','Các hệ quản trị CSDL',4);
Insert into MONHOC (MAMH,TENMH,SOTINCHI) values ('IT002','Kiểm thử phần mềm',3);
Insert into MONHOC (MAMH,TENMH,SOTINCHI) values ('1221064','Công nghệ phần mềm',4);
Insert into MONHOC (MAMH,TENMH,SOTINCHI) values ('1222024','Cơ sở dữ liệu nâng cao',4);

Insert into SINHVIEN (MASV,HOTEN,MAKHOA,MATKHAU) values ('114321','Minh Hoàng','CNTT','123456');
Insert into SINHVIEN (MASV,HOTEN,MAKHOA,MATKHAU) values ('114322','Trọng Nhân','CNTT','123456');
Insert into SINHVIEN (MASV,HOTEN,MAKHOA,MATKHAU) values ('114323','Trọng Nghĩa','CNTT','123456');

--------------------------------------------------------
--  DDL for Trigger TRG_AUDIT_DANGKY
--------------------------------------------------------
CREATE OR REPLACE NONEDITIONABLE TRIGGER "TRG_AUDIT_DANGKY" 
AFTER INSERT OR DELETE ON DANGKY
FOR EACH ROW
BEGIN
    IF INSERTING THEN
        INSERT INTO LICH_SU_HE_THONG (MaSV, HanhDong) 
        VALUES (:NEW.MaSV, u'ĐĂNG KÝ môn học phần: ' || :NEW.MaLop);
    ELSIF DELETING THEN
        INSERT INTO LICH_SU_HE_THONG (MaSV, HanhDong) 
        VALUES (:OLD.MaSV, u'HỦY môn học phần: ' || :OLD.MaLop);
    END IF;
END;
/
ALTER TRIGGER "TRG_AUDIT_DANGKY" ENABLE;

--------------------------------------------------------
--  DDL for Trigger TRG_HUY_MON
--------------------------------------------------------
CREATE OR REPLACE NONEDITIONABLE TRIGGER "TRG_HUY_MON" 
AFTER DELETE ON DANGKY
FOR EACH ROW
BEGIN
    UPDATE LOPHOCPHAN SET SiSoHienTai = SiSoHienTai - 1 WHERE MaLop = :OLD.MaLop;
END;
/
ALTER TRIGGER "TRG_HUY_MON" ENABLE;

--------------------------------------------------------
--  DDL for Package PKG_QUANLY_DK
--------------------------------------------------------
CREATE OR REPLACE NONEDITIONABLE PACKAGE "PKG_QUANLY_DK" AS
    PROCEDURE SP_DANGKY(p_MaSV VARCHAR2, p_MaLop VARCHAR2, p_Msg OUT NVARCHAR2);
    PROCEDURE SP_HUY_DANGKY(p_MaSV VARCHAR2, p_MaLop VARCHAR2, p_Msg OUT NVARCHAR2);
END PKG_QUANLY_DK;
/

--------------------------------------------------------
--  DDL for Package Body PKG_QUANLY_DK
--------------------------------------------------------
CREATE OR REPLACE NONEDITIONABLE PACKAGE BODY "PKG_QUANLY_DK" AS
    PROCEDURE SP_DANGKY(p_MaSV VARCHAR2, p_MaLop VARCHAR2, p_Msg OUT NVARCHAR2) IS
        v_SiSoHienTai NUMBER; v_SiSoToiDa NUMBER;
        v_TongTinChiHienTai NUMBER := 0; v_TinChiMonMoi NUMBER := 0;
        v_LoaiLop VARCHAR2(2); v_MaLopGoc VARCHAR2(15); v_Count NUMBER;
    BEGIN
        SELECT SiSoHienTai, SiSoToiDa, LoaiLop, MaLopGoc 
        INTO v_SiSoHienTai, v_SiSoToiDa, v_LoaiLop, v_MaLopGoc 
        FROM LOPHOCPHAN WHERE MaLop = p_MaLop FOR UPDATE;

        IF v_LoaiLop = 'TH' THEN
            SELECT COUNT(*) INTO v_Count FROM DANGKY WHERE MaSV = p_MaSV AND MaLop = v_MaLopGoc;
            IF v_Count = 0 THEN
                p_Msg := u'Lỗi: Bạn phải đăng ký lớp Lý thuyết trước khi chọn Thực hành!'; ROLLBACK; RETURN;
            END IF;
        END IF;

        SELECT COUNT(*) INTO v_Count FROM DANGKY DK JOIN LOPHOCPHAN LHP ON DK.MaLop = LHP.MaLop 
        WHERE DK.MaSV = p_MaSV AND LHP.MaMH = (SELECT MaMH FROM LOPHOCPHAN WHERE MaLop = p_MaLop);

        IF v_Count = 0 THEN
            SELECT SoTinChi INTO v_TinChiMonMoi FROM LOPHOCPHAN LHP JOIN MONHOC MH ON LHP.MaMH = MH.MaMH WHERE LHP.MaLop = p_MaLop;
        END IF;

        SELECT NVL(SUM(MH.SoTinChi), 0) INTO v_TongTinChiHienTai FROM (SELECT DISTINCT LHP.MaMH FROM DANGKY DK JOIN LOPHOCPHAN LHP ON DK.MaLop = LHP.MaLop WHERE DK.MaSV = p_MaSV) T JOIN MONHOC MH ON T.MaMH = MH.MaMH;

        IF (v_TongTinChiHienTai + v_TinChiMonMoi) > 15 THEN
            p_Msg := u'Lỗi quy chế: Tổng số tín chỉ vượt quá 15 TC!'; ROLLBACK; RETURN;
        END IF;
        IF v_SiSoHienTai >= v_SiSoToiDa THEN
            p_Msg := u'Rất tiếc, lớp học phần này đã đầy!'; ROLLBACK; RETURN;
        END IF;

        INSERT INTO DANGKY (MaSV, MaLop) VALUES (p_MaSV, p_MaLop);
        UPDATE LOPHOCPHAN SET SiSoHienTai = SiSoHienTai + 1 WHERE MaLop = p_MaLop;
        COMMIT; p_Msg := u'Đăng ký thành công!';
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN p_Msg := u'Bạn đã đăng ký lớp này rồi!'; ROLLBACK;
        WHEN OTHERS THEN p_Msg := u'Lỗi hệ thống: ' || SQLERRM; ROLLBACK;
    END SP_DANGKY;

    PROCEDURE SP_HUY_DANGKY(p_MaSV VARCHAR2, p_MaLop VARCHAR2, p_Msg OUT NVARCHAR2) IS
        v_LoaiLop VARCHAR2(2); v_Count NUMBER;
    BEGIN
        SELECT LoaiLop INTO v_LoaiLop FROM LOPHOCPHAN WHERE MaLop = p_MaLop;

        IF v_LoaiLop = 'LT' THEN
            SELECT COUNT(*) INTO v_Count FROM DANGKY DK JOIN LOPHOCPHAN LHP ON DK.MaLop = LHP.MaLop 
            WHERE DK.MaSV = p_MaSV AND LHP.MaLopGoc = p_MaLop;

            IF v_Count > 0 THEN
                p_Msg := u'Lỗi: Bạn phải hủy nhóm Thực hành trước khi hủy lớp Lý thuyết!'; RETURN;
            END IF;
        END IF;

        DELETE FROM DANGKY WHERE MaSV = p_MaSV AND MaLop = p_MaLop;
        IF SQL%ROWCOUNT > 0 THEN COMMIT; p_Msg := u'Hủy đăng ký thành công!'; ELSE p_Msg := u'Lỗi hủy môn!'; END IF;
    END SP_HUY_DANGKY;
END PKG_QUANLY_DK;
/

--------------------------------------------------------
--  DDL for Function FUNC_TINH_HOCPHI
--------------------------------------------------------
CREATE OR REPLACE NONEDITIONABLE FUNCTION "FUNC_TINH_HOCPHI" (p_MaSV IN VARCHAR2) RETURN NUMBER IS
    v_TongTinChi NUMBER := 0;
BEGIN
    SELECT NVL(SUM(MH.SoTinChi), 0) INTO v_TongTinChi
    FROM (
        SELECT DISTINCT LHP.MaMH FROM DANGKY DK JOIN LOPHOCPHAN LHP ON DK.MaLop = LHP.MaLop WHERE DK.MaSV = p_MaSV
    ) T JOIN MONHOC MH ON T.MaMH = MH.MaMH;
    RETURN v_TongTinChi * 850000;
END;
/

--------------------------------------------------------
--  Constraints 
--------------------------------------------------------
ALTER TABLE "SINHVIEN" ADD PRIMARY KEY ("MASV") ENABLE;
ALTER TABLE "KHOA" ADD PRIMARY KEY ("MAKHOA") ENABLE;
ALTER TABLE "LOPHOCPHAN" ADD PRIMARY KEY ("MALOP") ENABLE;
ALTER TABLE "MONHOC" ADD PRIMARY KEY ("MAMH") ENABLE;
ALTER TABLE "LICH_SU_HE_THONG" MODIFY ("LOGID" NOT NULL ENABLE);
ALTER TABLE "LICH_SU_HE_THONG" ADD PRIMARY KEY ("LOGID") ENABLE;
ALTER TABLE "DANGKY" ADD PRIMARY KEY ("MASV", "MALOP") ENABLE;

ALTER TABLE "LOPHOCPHAN" ADD CHECK (LoaiLop IN ('LT', 'TH')) ENABLE;
ALTER TABLE "MONHOC" ADD CHECK (SoTinChi > 0) ENABLE;

ALTER TABLE "SINHVIEN" ADD FOREIGN KEY ("MAKHOA") REFERENCES "KHOA" ("MAKHOA") ENABLE;
ALTER TABLE "DANGKY" ADD FOREIGN KEY ("MASV") REFERENCES "SINHVIEN" ("MASV") ENABLE;
ALTER TABLE "DANGKY" ADD FOREIGN KEY ("MALOP") REFERENCES "LOPHOCPHAN" ("MALOP") ENABLE;
ALTER TABLE "LOPHOCPHAN" ADD FOREIGN KEY ("MAMH") REFERENCES "MONHOC" ("MAMH") ENABLE;
ALTER TABLE "LOPHOCPHAN" ADD FOREIGN KEY ("MALOPGOC") REFERENCES "LOPHOCPHAN" ("MALOP") ENABLE;


COMMIT;
-- 1. Thêm cột thời gian, địa điểm vào bảng LOPHOCPHAN
ALTER TABLE LOPHOCPHAN ADD (THU NUMBER, TIET_BD NUMBER, SO_TIET NUMBER, PHONG VARCHAR2(20));

-- 2. Cập nhật dữ liệu mẫu cho vài môn để test
UPDATE LOPHOCPHAN SET THU = 2, TIET_BD = 1, SO_TIET = 3, PHONG = 'A.101' WHERE MALOP = 'LHP_KTPM_01';
UPDATE LOPHOCPHAN SET THU = 3, TIET_BD = 7, SO_TIET = 3, PHONG = 'PM.02' WHERE MALOP = 'LHP_KTPM_01_TH1';
UPDATE LOPHOCPHAN SET THU = 4, TIET_BD = 4, SO_TIET = 2, PHONG = 'B.205' WHERE MALOP = 'LHP_CSDL_01';
COMMIT;

-- 3. Cập nhật lại View để lấy được các cột mới này ra
CREATE OR REPLACE FORCE VIEW "V_DSSV_DANGKY" AS 
  SELECT 
    SV.MaSV, SV.HoTen, LHP.MaLop, MH.TenMH, MH.SoTinChi, DK.NgayDK,
    LHP.Thu, LHP.Tiet_BD, LHP.So_Tiet, LHP.Phong
FROM DANGKY DK 
JOIN SINHVIEN SV ON DK.MaSV = SV.MaSV
JOIN LOPHOCPHAN LHP ON DK.MaLop = LHP.MaLop 
JOIN MONHOC MH ON LHP.MaMH = MH.MaMH;

CREATE OR REPLACE FORCE NONEDITIONABLE VIEW "V_DSSV_DANGKY" 
("MASV", "HOTEN", "MALOP", "TENMH", "SOTINCHI", "NGAYDK", "THU", "TIET_BD", "SO_TIET", "PHONG") AS 
  SELECT 
    SV.MaSV, 
    SV.HoTen, 
    LHP.MaLop, 
    MH.TenMH, 
    MH.SoTinChi, 
    DK.NgayDK,
    LHP.Thu, 
    LHP.Tiet_BD, 
    LHP.So_Tiet, 
    LHP.Phong
FROM DANGKY DK 
JOIN SINHVIEN SV ON DK.MaSV = SV.MaSV
JOIN LOPHOCPHAN LHP ON DK.MaLop = LHP.MaLop 
JOIN MONHOC MH ON LHP.MaMH = MH.MaMH;

SELECT * FROM V_DSSV_DANGKY;


