CREATE DATABASE QuanLyKaraokeShop
GO


USE QuanLyKaraokeShop
GO

--Food
--Room
--FoodCategory
--Account
--Bill
--BillInfo
CREATE TABLE Room
(
	id INT IDENTITY PRIMARY KEY,
	name NVARCHAR(100) NOT NULL DEFAULT N'Chưa có tên',
	status NVARCHAR(100) NOT NULL DEFAULT N'Trống'
)
GO

ALTER TABLE dbo.Room
ADD pricePerHour FLOAT DEFAULT 100000;  -- Giá phòng mặc định 100k/giờ
GO

CREATE TABLE Account
(
	UserName NVARCHAR(100) PRIMARY KEY,
	DisplayName NVARCHAR(100) NOT NULL DEFAULT N'Nhân viên',
	PassWord NVARCHAR(1000) NOT NULL DEFAULT 0,
	Type INT NOT NULL DEFAULT 0

)
GO

ALTER TABLE dbo.Account
ADD Phone NVARCHAR(20) NULL;
GO


CREATE TABLE FoodCategory
(
	id INT IDENTITY PRIMARY KEY,
	name NVARCHAR(100) DEFAULT N'Chưa có tên' NOT NULL
)
GO

CREATE TABLE Food
(
	id INT IDENTITY PRIMARY KEY,
	name NVARCHAR(100) NOT NULL,
	idCategory INT NOT NULL,
	price FLOAT NOT NULL DEFAULT 0
	FOREIGN KEY (idCategory) REFERENCES dbo.FoodCategory(id)
)
GO

CREATE TABLE Bill
(
	id INT IDENTITY PRIMARY KEY,
	DateCheckIn DATETIME NOT NULL DEFAULT GETDATE(),
	DateCheckOut DATETIME,
	idRoom INT NOT NULL,
	status INT NOT NULL DEFAULT 0
	FOREIGN KEY (idRoom) REFERENCES dbo.Room(id)
)
GO



ALTER TABLE dbo.Bill
ADD totalHour FLOAT DEFAULT 0;
GO

ALTER TABLE dbo.Bill
ADD discount INT
GO 

UPDATE dbo.Bill SET discount = 0
GO

ALTER TABLE dbo.Bill ADD totalPrice FLOAT

CREATE TABLE BillInfo
(
	id INT IDENTITY PRIMARY KEY,
	idBill INT NOT NULL,
	idFood INT NOT NULL,
	count INT NOT NULL DEFAULT 0
	FOREIGN KEY (idBill) REFERENCES dbo.Bill(id),
	FOREIGN KEY (idFood) REFERENCES dbo.Food(id)
)
GO

CREATE TABLE Maintenance (
    id INT IDENTITY PRIMARY KEY,            
    idRoom INT NOT NULL,                    
    reportDate DATE NOT NULL DEFAULT GETDATE(), 
    fixDate DATE NULL,                      
    status NVARCHAR(100) NOT NULL DEFAULT N'Chưa xử lý', 
    cost FLOAT DEFAULT 0,                   
    note NVARCHAR(500) NULL,                
    FOREIGN KEY (idRoom) REFERENCES dbo.Room(id)
)
GO

CREATE TABLE Staff (
    id INT IDENTITY PRIMARY KEY,
    fullName NVARCHAR(100) NOT NULL,
    gender NVARCHAR(10),
    birthDate DATE,
    phone NVARCHAR(20),
    position NVARCHAR(100),
    salary FLOAT DEFAULT 0,
    userName NVARCHAR(100),
    FOREIGN KEY (userName) REFERENCES dbo.Account(UserName)
)
GO


INSERT INTO dbo.Account
	(	UserName,
		DisplayName,
		PassWord,
		Type
	)
VALUES (
	N'Dat',
	N'Dat Nguyen',
	N'1',
	1
)

INSERT INTO dbo.Account
	(	UserName,
		DisplayName,
		PassWord,
		Type
	)
VALUES (
	N'Staff',
	N'Staff',
	N'1',
	0	
)
GO

CREATE PROC USP_GetAccountByUserName
@userName nvarchar (100)
AS
BEGIN
	SELECT * FROM dbo.Account WHERE Username = @userName
END
GO

EXEC dbo.USP_GetAccountByUserName @userName = N'Dat'
GO

SELECT * FROM dbo.Account WHERE username = N'Dat' AND Password = N'1'
GO

CREATE PROC USP_Login
@userName nvarchar(100), @passWord nvarchar(100)
AS
BEGIN
	SELECT * FROM dbo.Account WHERE UserName = @userName COLLATE Latin1_General_CS_AS AND PassWord = @passWord COLLATE Latin1_General_CS_AS
END
GO

--them Phong
DECLARE @i INT = 1
WHILE @i <= 10
BEGIN
	INSERT dbo.Room (name) VALUES (N'Phòng ' + CAST(@i AS nvarchar(100)))
	SET @i = @i + 1
END
GO

CREATE PROC USP_GetRoomList
AS SELECT * FROM dbo.Room
GO

/*UPDATE dbo.Room SET STATUS = N'Co nguoi' WHERE id = 3*/

EXEC dbo.USP_GetRoomList

--them Category
INSERT dbo.FoodCategory (name) VALUES (N'Bia')
INSERT dbo.FoodCategory (name) VALUES (N'Trái cây')
INSERT dbo.FoodCategory (name) VALUES (N'Khô')
INSERT dbo.FoodCategory (name) VALUES (N'Snack')
INSERT dbo.FoodCategory (name) VALUES (N'Nước')
INSERT dbo.FoodCategory (name) VALUES (N'Khăn')

--them Mon an
INSERT dbo.Food (name, idCategory, price) VALUES (N'Bia Tiger',1,30000)
INSERT dbo.Food (name, idCategory, price) VALUES (N'Bia Sài Gòn',1,30000)
INSERT dbo.Food (name, idCategory, price) VALUES (N'Bia Heineken',1,35000)
INSERT dbo.Food (name, idCategory, price) VALUES (N'Dưa Hấu',2,20000)
INSERT dbo.Food (name, idCategory, price) VALUES (N'Táo',2,20000)
INSERT dbo.Food (name, idCategory, price) VALUES (N'Mận',2,20000)
INSERT dbo.Food (name, idCategory, price) VALUES (N'Ổi',2,20000)
INSERT dbo.Food (name, idCategory, price) VALUES (N'Khô Heo',3,50000)
INSERT dbo.Food (name, idCategory, price) VALUES (N'Khô Gà',3,50000)
INSERT dbo.Food (name, idCategory, price) VALUES (N'Khô Bò',3,50000)
INSERT dbo.Food (name, idCategory, price) VALUES (N'Snack Khoai Tây',4,25000)
INSERT dbo.Food (name, idCategory, price) VALUES (N'Snack Cà Chua',4,20000)
INSERT dbo.Food (name, idCategory, price) VALUES (N'Snack Bí Đỏ',4,20000)
INSERT dbo.Food (name, idCategory, price) VALUES (N'Nước Suôi',5,22000)
INSERT dbo.Food (name, idCategory, price) VALUES (N'Sting',5,25000)
INSERT dbo.Food (name, idCategory, price) VALUES (N'7Up',5,25000)
INSERT dbo.Food (name, idCategory, price) VALUES (N'Pepsi',5,25000)
INSERT dbo.Food (name, idCategory, price) VALUES (N'Khăn Lạnh',6,7000)

--them Bill
INSERT dbo.Bill (DateCheckIn, DateCheckOut, idRoom, status)
VALUES ( GETDATE(), null, 1, 0)

INSERT dbo.Bill (DateCheckIn, DateCheckOut, idRoom, status)
VALUES ( GETDATE(), null, 2, 0)

INSERT dbo.Bill (DateCheckIn, DateCheckOut, idRoom, status)
VALUES ( GETDATE(), GETDATE(), 2, 1)

--them BiillInfo
INSERT dbo.BillInfo (idBill, idFood, count) VALUES (1,1,2)
INSERT dbo.BillInfo (idBill, idFood, count) VALUES (1,4,2)
INSERT dbo.BillInfo (idBill, idFood, count) VALUES (2,5,4)
INSERT dbo.BillInfo (idBill, idFood, count) VALUES (1,1,2)
INSERT dbo.BillInfo (idBill, idFood, count) VALUES (3,5,2)
GO


/*SELECT * FROM dbo.Room
SELECT * FROM dbo.FoodCategory
SELECT * FROM dbo.Food
SELECT * FROM dbo.Bill
SELECT * FROM dbo.BillInfo

SELECT * FROM dbo.Bill WHERE idRoom = 2 AND status = 1

SELECT * FROM dbo.BillInfo WHERE idBill = 5

SELECT f.name, bi.count, f.price, f.price*bi.count AS totalPrice FROM dbo.BillInfo AS bi, dbo.Bill AS b, dbo.Food AS f
WHERE bi.idBill = b.id AND bi.idFood = f.id AND b.status = 0 AND b.idRoom = 2
GO*/

CREATE PROC USP_InsertBill
@idRoom INT
AS
BEGIN
	INSERT dbo.Bill (DateCheckIn, DateCheckOut, idRoom, status, discount)
    VALUES (GETDATE(), NULL, @idRoom, 0, 0)

    UPDATE dbo.Room 
    SET status = N'Có người'
    WHERE id = @idRoom
END
GO

CREATE PROC USP_InsertBillInfo
@idBill INT, @idFood INT, @count INT
AS
BEGIN 

	DECLARE @isExitBillInfo INT
	DECLARE @foodCount INT = 1
	SELECT @isExitBillInfo = id, @foodCount = b.count FROM dbo.BillInfo as b WHERE idBill = @idBill AND idFood = @idFood

	IF (@isExitBillInfo > 0)
	BEGIN
		DECLARE @newCount INT = @foodCount + @count
		IF (@newCount > 0)
			UPDATE dbo.BillInfo SET count = @foodCount + @count WHERE idFood = @idFood
		ELSE
			DELETE dbo.BillInfo WHERE idBill = @idBill AND idFood = @idFood
	END
	ELSE
	BEGIN
		INSERT dbo.BillInfo (idBill, idFood, count)
		VALUES (@idBill, @idFood, @count)
	END

END
GO

/*DELETE BillInfo
DELETE Bill
GO*/

CREATE TRIGGER UTG_UpdateBillInfo
ON dbo.BillInfo FOR INSERT, UPDATE
AS
BEGIN 
	DECLARE @idBill INT
	SELECT @idBill = idBill FROM inserted
	DECLARE @idRoom INT
	SELECT @idRoom = idRoom FROM dbo.Bill WHERE id = @idBill AND status = 0
	DECLARE @count INT
	SELECT @count = COUNT (*) FROM dbo.BillInfo WHERE idBill = @idBill
	IF (@count > 0)
		UPDATE dbo.Room SET status = N'Có người' WHERE id = @idRoom
	ELSE
		UPDATE dbo.Room SET status = N'Trống' WHERE id = @idRoom
END
GO



CREATE TRIGGER UTG_UpdateBill
ON dbo.Bill FOR UPDATE
AS
BEGIN 
	DECLARE @idBill INT
	SELECT @idBill = id FROM inserted
	DECLARE @idRoom INT
	SELECT @idRoom = idRoom FROM dbo.Bill WHERE id = @idBill
	DECLARE @count int = 0
	SELECT @count = COUNT(*) FROM dbo.Bill WHERE idRoom = @idRoom AND status = 0
	IF (@count = 0)
		UPDATE dbo.Room SET status = N'Trống' WHERE id = @idRoom
END
GO


ALTER PROC USP_SwitchRoom
@idRoom1 int, @idRoom2 int
AS BEGIN 
	DECLARE @idFirstBill int
	DECLARE @idSecondBill int
	DECLARE @isFirstRoomEmty INT = 1
	DECLARE @isSecondRoomEmty INT = 1


	SELECT @idFirstBill = id FROM dbo.Bill WHERE idRoom = @idRoom1 AND status = 0
	SELECT @idSecondBill = id FROM dbo.Bill WHERE idRoom = @idRoom2 AND status = 0
	IF (@idFirstBill is NULL)
	BEGIN 
		INSERT dbo.Bill (DateCheckIn, DateCheckOut, idRoom, status)
		VALUES (GETDATE(), NULL, @idRoom1, 0)
		SELECT @idFirstBill = MAX(id) FROM dbo.Bill WHERE idRoom = @idRoom1 AND status = 0
		
	END

	SELECT @isFirstRoomEmty = COUNT (*) FROM dbo.BillInfo WHERE idBill = @idFirstBill

	IF (@idSecondBill is NULL)
	BEGIN 
		INSERT dbo.Bill (DateCheckIn, DateCheckOut, idRoom, status)
		VALUES (GETDATE(), NULL, @idRoom2, 0)
		SELECT @idSecondBill = MAX(id) FROM dbo.Bill WHERE idRoom = @idRoom2 AND status = 0
	END

	SELECT @isSecondRoomEmty = COUNT (*) FROM dbo.BillInfo WHERE idBill = @idSecondBill

	SELECT id INTO IDBillInfoRoom FROM dbo.BillInfo WHERE idBill = @idSecondBill
	UPDATE dbo.BillInfo SET idBill = @idSecondBill WHERE idBill = @idFirstBill
	UPDATE dbo.BillInfo SET idBill = @idFirstBill WHERE id IN (SELECT * FROM IDBillInfoRoom)
	DROP TABLE IDBillInfoRoom

	IF (@isFirstRoomEmty = 0)
		UPDATE dbo.Room SET status = N'Trống' WHERE id = @idRoom2

	IF (@isSecondRoomEmty = 0)
		UPDATE dbo.Room SET status = N'Trống' WHERE id = @idRoom1

END
GO





/*DELETE dbo.BillInfo
DELETE dbo.Bill
GO*/
ALTER PROC USP_GetListBillByDate
    @checkIn DATE,
    @checkOut DATE
AS
BEGIN
    SELECT 
        r.name AS [Tên phòng],
        b.totalPrice AS [Tổng tiền],
        b.DateCheckIn AS [Ngày vào],
        b.DateCheckOut AS [Ngày ra],
        b.discount AS [Giảm giá],
        b.id AS [Mã hóa đơn]
    FROM dbo.Bill AS b
    JOIN dbo.Room AS r ON b.idRoom = r.id
    WHERE b.status = 1
      AND b.DateCheckIn >= @checkIn
      AND b.DateCheckOut < DATEADD(DAY, 1, @checkOut)
    ORDER BY b.DateCheckOut DESC;
END
GO



CREATE PROC USP_UpdateAccount
@userName NVARCHAR(100),
@displayName NVARCHAR(100),
@password NVARCHAR(100),
@newPassword NVARCHAR(100),
@phone NVARCHAR(20)
AS
BEGIN
    -- Kiểm tra mật khẩu cũ
    IF EXISTS (SELECT 1 FROM dbo.Account WHERE UserName = @userName AND Password = @password)
    BEGIN
        -- Nếu không đổi mật khẩu thì giữ nguyên mật khẩu cũ
        IF (@newPassword IS NULL OR @newPassword = '')
        BEGIN
            UPDATE dbo.Account
            SET DisplayName = @displayName,
                Phone = @phone
            WHERE UserName = @userName
        END
        ELSE
        BEGIN
            UPDATE dbo.Account
            SET DisplayName = @displayName,
                Password = @newPassword,
                Phone = @phone
            WHERE UserName = @userName
        END
    END
END
GO

CREATE PROC USP_InsertAccount
@userName NVARCHAR(100),
@displayName NVARCHAR(100),
@type INT,
@phone NVARCHAR(20)
AS
BEGIN
    -- Tạo tài khoản, mật khẩu mặc định: 1
    INSERT INTO Account(userName, displayName, password, phone, type)
    VALUES (@userName, @displayName, '1', @phone, @type)
END
GO


CREATE TRIGGER UTG_DeleteBillInfo 
ON dbo.BillInfo FOR DELETE
AS
BEGIN
	DECLARE @idBillInfo INT
	DECLARE @idBill INT
	SELECT @idBillInfo = id, @idBill = deleted.idBill FROM deleted

	DECLARE @idRoom INT
	SELECT @idRoom = idRoom FROM dbo.Bill WHERE id = @idBill
	DECLARE @count INT = 0
	SELECT @count = COUNT(*) FROM dbo.BillInfo AS bi, dbo.Bill AS b WHERE b.id = bi.idBill AND b.id = @idBill AND b.status = 0

	IF (@count = 0)
		UPDATE dbo.Room SET status = N'Trống' WHERE id = @idRoom

END
GO

CREATE PROC USP_GetListBillByDateAndPage
    @checkIn DATE,
    @checkOut DATE,
    @page INT
AS
BEGIN
    DECLARE @pageRows INT = 10
    DECLARE @selectRows INT = @pageRows
    DECLARE @exceptRows INT = (@page - 1) * @pageRows

    ;WITH BillShow AS
    (
        SELECT 
            b.id,
            r.name AS [Tên bàn],
            b.totalPrice AS [Tổng tiền],
            b.DateCheckIn AS [Ngày vào],
            b.DateCheckOut AS [Ngày ra],
            b.discount AS [Giảm giá]
        FROM dbo.Bill AS b
        JOIN dbo.Room AS r ON b.idRoom = r.id
        WHERE b.status = 1
          AND b.DateCheckIn >= @checkIn
          AND b.DateCheckOut < DATEADD(DAY, 1, @checkOut)
    )
    SELECT TOP (@selectRows) * 
    FROM BillShow
    WHERE id NOT IN (SELECT TOP (@exceptRows) id FROM BillShow)
    ORDER BY [Ngày ra] DESC;
END
GO



CREATE PROC USP_GetNumBillByDate
@checkIn date, @checkOut date
AS
BEGIN
	SELECT COUNT(*)
	FROM dbo.Bill AS b,dbo.Room AS r, dbo.BillInfo AS bi, dbo.Food AS f
	WHERE DateCheckIn >= @checkIn and DateCheckOut <= @checkOut AND b.status = 1
	AND r.id = b.idRoom
END
GO


CREATE PROC USP_SearchMaintenance
    @keyword NVARCHAR(200) = NULL,  
    @fromDate DATE = NULL,
    @toDate DATE = NULL
AS
BEGIN
    SELECT 
        m.id AS ID,
        m.idRoom AS idRoom,
        m.reportDate AS ReportDate,
        m.fixDate AS FixDate,
        m.status AS Status,
        m.cost AS Cost,
        m.note AS Note
    FROM dbo.Maintenance m
    JOIN dbo.Room r ON m.idRoom = r.id
    WHERE 
        (@keyword IS NULL OR @keyword = '' 
            OR m.idRoom LIKE N'%' + @keyword + '%' 
            OR m.note LIKE N'%' + @keyword + '%')
        AND (@fromDate IS NULL OR m.reportDate >= @fromDate)
        AND (@toDate IS NULL OR m.reportDate <= @toDate)
    ORDER BY m.reportDate DESC;
END
GO


-- Thêm bảo trì mới
/*CREATE PROC USP_InsertMaintenance
@idRoom INT, @reportDate DATE, @fixDate DATE, @status NVARCHAR(100), @cost FLOAT, @note NVARCHAR(500)
AS
BEGIN
    INSERT INTO dbo.Maintenance (idRoom, reportDate, fixDate, status, cost, note)
    VALUES (@idRoom, @reportDate, @fixDate, @status, @cost, @note)
END
GO

-- Sửa bảo trì
CREATE PROC USP_UpdateMaintenance
@id INT, @idRoom INT, @reportDate DATE, @fixDate DATE, @status NVARCHAR(100), @cost FLOAT, @note NVARCHAR(500)
AS
BEGIN
    UPDATE dbo.Maintenance
    SET idRoom = @idRoom,
        reportDate = @reportDate,
        fixDate = @fixDate,
        status = @status,
        cost = @cost,
        note = @note
    WHERE id = @id
END
GO*/

ALTER PROC USP_InsertMaintenance
    @idRoom INT, @reportDate DATE, @fixDate DATE, @status NVARCHAR(100), @cost FLOAT, @note NVARCHAR(500)
AS
BEGIN
    -- Kiểm tra phòng có tồn tại không
    IF NOT EXISTS (SELECT 1 FROM Room WHERE id = @idRoom)
    BEGIN
        RAISERROR (N'Phòng không tồn tại!', 16, 1);
        RETURN;
    END

    -- Chỉ cho thêm nếu phòng đang là "Đang bảo trì"
    IF NOT EXISTS (SELECT 1 FROM Room WHERE id = @idRoom AND status = N'Đang bảo trì')
    BEGIN
        RAISERROR (N'Chỉ phòng đang bảo trì mới được thêm thông tin bảo trì!', 16, 1);
        RETURN;
    END

    INSERT INTO dbo.Maintenance (idRoom, reportDate, fixDate, status, cost, note)
    VALUES (@idRoom, @reportDate, @fixDate, @status, @cost, @note)
END
GO

ALTER PROC USP_UpdateMaintenance
    @id INT, @idRoom INT, @reportDate DATE, @fixDate DATE, @status NVARCHAR(100), @cost FLOAT, @note NVARCHAR(500)
AS
BEGIN
    IF NOT EXISTS (SELECT 1 FROM Room WHERE id = @idRoom)
    BEGIN
        RAISERROR (N'Phòng không tồn tại!', 16, 1);
        RETURN;
    END

    IF NOT EXISTS (SELECT 1 FROM Room WHERE id = @idRoom AND status = N'Đang bảo trì')
    BEGIN
        RAISERROR (N'Chỉ phòng đang bảo trì mới được sửa thông tin!', 16, 1);
        RETURN;
    END

    UPDATE dbo.Maintenance
    SET idRoom = @idRoom,
        reportDate = @reportDate,
        fixDate = @fixDate,
        status = @status,
        cost = @cost,
        note = @note
    WHERE id = @id
END
GO


-- Xoá bảo trì
CREATE PROC USP_DeleteMaintenance
@id INT
AS
BEGIN
    DELETE dbo.Maintenance WHERE id = @id
END
GO

-- Lấy danh sách bảo trì
CREATE PROC USP_GetMaintenanceList
AS
BEGIN
    SELECT m.id,
           m.idRoom,
           m.reportDate,
           m.fixDate,
           m.status,
           m.cost,
           m.note 
    FROM dbo.Maintenance AS m
    JOIN dbo.Room AS r ON m.idRoom = r.id
END
GO

INSERT INTO Maintenance (idRoom, reportDate, fixDate, status, cost, note)
VALUES 
(1, '2025-10-01', '2025-10-03', N'Đã sửa', 150000, N'Thay máy lạnh.'),
(2, '2025-10-05', NULL, N'Đang chờ', 0, N'Bóng đèn bị hỏng.'),
(3, '2025-10-10', '2025-10-12', N'Đã sửa', 80000, N'Sửa khóa cửa.'),
(1, '2025-10-13', NULL, N'Đang xử lý', 0, N'Lỗi âm thanh.'),
(2, '2025-10-15', NULL, N'Đang chờ', 0, N'Máy lạnh kêu to.');

GO
CREATE PROC USP_SearchStaff
    @keyword NVARCHAR(200)
AS
BEGIN
    SELECT 
           id AS [Mã NV],
           fullName AS [Họ tên],
           gender AS [Giới tính],
           birthDate AS [Ngày sinh],
           phone AS [SĐT],
           position AS [Chức vụ],
           salary AS [Lương],
           userName AS [Tài khoản]
    FROM dbo.Staff
    WHERE 
        fullName LIKE N'%' + @keyword + '%'
        OR phone LIKE N'%' + @keyword + '%'
        OR position LIKE N'%' + @keyword + '%'
        OR userName LIKE N'%' + @keyword + '%';
END
GO

CREATE PROC USP_GetStaffList
AS
BEGIN
    SELECT id AS [Mã NV],
           fullName AS [Họ tên],
           gender AS [Giới tính],
           birthDate AS [Ngày sinh],
           phone AS [SĐT],
           position AS [Chức vụ],
           salary AS [Lương],
           userName AS [Tài khoản]
    FROM dbo.Staff
END
GO

CREATE PROC USP_InsertStaff
    @fullName NVARCHAR(100),
    @gender NVARCHAR(10),
    @birthDate DATE,
    @phone NVARCHAR(20),
    @position NVARCHAR(100),
    @salary FLOAT,
    @userName NVARCHAR(100)
AS
BEGIN
    INSERT INTO dbo.Staff (fullName, gender, birthDate, phone, position, salary, userName)
    VALUES (@fullName, @gender, @birthDate, @phone, @position, @salary, @userName)
END
GO

CREATE PROC USP_UpdateStaff
    @id INT,
    @fullName NVARCHAR(100),
    @gender NVARCHAR(10),
    @birthDate DATE,
    @phone NVARCHAR(20),
    @position NVARCHAR(100),
    @salary FLOAT,
    @userName NVARCHAR(100)
AS
BEGIN
    UPDATE dbo.Staff
    SET fullName = @fullName,
        gender = @gender,
        birthDate = @birthDate,
        phone = @phone,
        position = @position,
        salary = @salary,
        userName = @userName
    WHERE id = @id
END
GO

CREATE PROC USP_DeleteStaff
    @id INT
AS
BEGIN
    DELETE FROM dbo.Staff WHERE id = @id
END
GO

INSERT INTO Staff (fullName, gender, birthDate, phone, position, salary)
VALUES 
(N'Nguyễn Văn An', N'Nam', '1995-02-10', N'0905123456', N'Lễ tân', 7000000),

(N'Lê Thị Hoa', N'Nữ', '1998-07-21', N'0912233445', N'Phục vụ', 6500000),

(N'Trần Minh Quân', N'Nam', '1992-11-03', N'0988111222', N'Kỹ thuật viên', 8000000),

(N'Phạm Thị Hằng', N'Nữ', '1990-04-18', N'0977333444', N'Quản lý ca', 9000000),

(N'Hoàng Đức Long', N'Nam', '1997-09-12', N'0934555666', N'Thu ngân', 7200000);

GO
CREATE PROC USP_CheckOut
    @idBill INT,
    @discount INT
AS
BEGIN
    DECLARE @idRoom INT;
    DECLARE @dateIn DATETIME;
    DECLARE @dateOut DATETIME = GETDATE();
    DECLARE @pricePerHour FLOAT;
    DECLARE @hourUsed FLOAT;
    DECLARE @foodTotal FLOAT;
    DECLARE @roomTotal FLOAT;
    DECLARE @totalPrice FLOAT;

    SELECT 
        @idRoom = idRoom,
        @dateIn = DateCheckIn
    FROM dbo.Bill WHERE id = @idBill;

    SELECT @pricePerHour = pricePerHour FROM dbo.Room WHERE id = @idRoom;
    IF @pricePerHour IS NULL SET @pricePerHour = 0;

    -- Tính giờ sử dụng (tối thiểu 0.5h)
    SET @hourUsed = DATEDIFF(MINUTE, @dateIn, @dateOut) / 60.0;
    IF @hourUsed < 0.5 SET @hourUsed = 0.5;

    -- Tính tiền đồ ăn
    SELECT @foodTotal = SUM(f.price * bi.count)
    FROM dbo.BillInfo bi
    JOIN dbo.Food f ON bi.idFood = f.id
    WHERE bi.idBill = @idBill;

    IF @foodTotal IS NULL SET @foodTotal = 0;

    -- Tính tiền phòng
    SET @roomTotal = @pricePerHour * @hourUsed;

    -- Tổng cộng (trừ giảm giá)
    SET @totalPrice = (@foodTotal + @roomTotal) - ((@foodTotal + @roomTotal) * @discount / 100.0);

    -- Cập nhật hóa đơn
    UPDATE dbo.Bill
    SET 
        DateCheckOut = @dateOut,
        status = 1,
        totalHour = @hourUsed,
        totalPrice = @totalPrice,
        discount = @discount
    WHERE id = @idBill;

    -- Cập nhật trạng thái phòng
    UPDATE dbo.Room SET status = N'Trống' WHERE id = @idRoom;
END
GO


CREATE PROC USP_GetFullReport
    @fromDate DATETIME,
    @toDate DATETIME
AS
BEGIN
    -----------------------------------------------------
    -- 1. Tổng hợp chung
    -----------------------------------------------------
    SELECT 
        (SELECT ISNULL(SUM(totalPrice), 0) 
         FROM Bill 
         WHERE status = 1 AND DateCheckOut BETWEEN @fromDate AND @toDate) AS [Tổng thu],

        (SELECT COUNT(*) 
         FROM Bill 
         WHERE status = 1 AND DateCheckOut BETWEEN @fromDate AND @toDate) AS [Tổng hóa đơn],

        (SELECT ISNULL(SUM(totalHour), 0) 
         FROM Bill 
         WHERE status = 1 AND DateCheckOut BETWEEN @fromDate AND @toDate) AS [Tổng giờ hát],

        (SELECT ISNULL(SUM(bi.count), 0) 
         FROM BillInfo bi 
         JOIN Bill b ON bi.idBill = b.id
         WHERE b.status = 1 AND b.DateCheckOut BETWEEN @fromDate AND @toDate) AS [Tổng món đã bán];

    -----------------------------------------------------
    -- 2. Doanh thu theo ngày
    -----------------------------------------------------
    SELECT 
        CAST(DateCheckOut AS DATE) AS Ngày,
        COUNT(*) AS [Số Hóa Đơn],
        SUM(totalPrice) AS [Doanh Thu],
        SUM(totalHour) AS [Giờ Hát]
    FROM Bill
    WHERE status = 1
      AND DateCheckOut BETWEEN @fromDate AND @toDate
    GROUP BY CAST(DateCheckOut AS DATE)
    ORDER BY Ngày;

    -----------------------------------------------------
    -- 3. Doanh thu theo phòng
    -----------------------------------------------------
    SELECT 
        r.name AS [Tên Phòng],
        COUNT(b.id) AS [Số Hóa Đơn],
        SUM(b.totalHour) AS [Giờ Hát],
        SUM(b.totalPrice) AS [Doanh Thu]
    FROM Bill b
    JOIN Room r ON b.idRoom = r.id
    WHERE b.status = 1
      AND b.DateCheckOut BETWEEN @fromDate AND @toDate
    GROUP BY r.name
    ORDER BY SUM(b.totalPrice) DESC;

    -----------------------------------------------------
    -- 4. Top món bán chạy
    -----------------------------------------------------
    SELECT 
        f.name AS [Tên Món],
        SUM(bi.count) AS [Số Lượng],
        SUM(bi.count * f.price) AS [Doanh Thu]
    FROM BillInfo bi
    JOIN Food f ON bi.idFood = f.id
    JOIN Bill b ON bi.idBill = b.id
    WHERE b.status = 1
      AND b.DateCheckOut BETWEEN @fromDate AND @toDate
    GROUP BY f.name, f.price
    ORDER BY SUM(bi.count) DESC;

END
GO


CREATE PROC USP_RegisterAccount
    @userName NVARCHAR(100),
    @displayName NVARCHAR(100),
    @password NVARCHAR(100),
    @phone NVARCHAR(20),
    @type INT
AS
BEGIN
    IF EXISTS (SELECT 1 FROM dbo.Account WHERE UserName = @userName)
    BEGIN
        RAISERROR('Tài khoản đã tồn tại!', 16, 1);
        RETURN;
    END
    
    INSERT INTO dbo.Account (UserName, DisplayName, PassWord, Phone, Type)
    VALUES (@userName, @displayName, @password, @phone, @type)
END
GO


CREATE PROC USP_ResetPassword_ByPhone
    @userName NVARCHAR(100),
    @phone NVARCHAR(20),
    @newPassword NVARCHAR(100)
AS
BEGIN
    IF NOT EXISTS (SELECT 1 FROM Account WHERE UserName = @userName AND Phone = @phone)
    BEGIN
        RAISERROR('Sai thông tin xác thực!', 16, 1)
        RETURN
    END
    
    UPDATE Account
    SET PassWord = @newPassword
    WHERE UserName = @userName
END
GO

ALTER PROC USP_DeleteRoom
    @idRoom INT
AS
BEGIN
    SET NOCOUNT ON;

    DECLARE @status NVARCHAR(100);

    SELECT @status = status FROM Room WHERE id = @idRoom;

    IF (@status = N'Có người' OR @status = N'Đang bảo trì')
    BEGIN
        SELECT -1 AS Result;  -- báo về C# để hiện thông báo
        RETURN;
    END

    -- Xóa dữ liệu liên quan
    DELETE FROM BillInfo WHERE idBill IN (SELECT id FROM Bill WHERE idRoom = @idRoom);
    DELETE FROM Bill WHERE idRoom = @idRoom;
    DELETE FROM Maintenance WHERE idRoom = @idRoom;

    -- Xóa phòng
    DELETE FROM Room WHERE id = @idRoom;

    SELECT 1 AS Result;
END
GO


