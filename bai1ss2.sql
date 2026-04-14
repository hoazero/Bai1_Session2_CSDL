-- Nguyên nhân sai lệch tiền bạc: Trong thương mại điện tử, các phép tính thuế (VAT), chiết khấu % 
-- hoặc chia nhỏ gói sản phẩm thường tạo ra nhiều hơn 2 chữ số thập phân. Khi bạn ép 
-- hệ thống chỉ lưu (18, 2), các con số lẻ ở hàng thứ 3 trở đi sẽ bị làm tròn ngay lập 
-- tức khi lưu vào Database.

-- Nguyên nhân lãng phí tài nguyên: Trong nhiều hệ quản trị CSDL (như MySQL/PostgreSQL), kiểu TEXT 
-- được lưu trữ ở một vùng nhớ riêng biệt (Off-page storage) bên ngoài bảng chính. 
-- Dù tên sản phẩm hay mô tả có ngắn, hệ thống vẫn phải tốn tài nguyên quản lý các 
-- con trỏ (pointers) và cấu trúc quản lý dữ liệu lớn.

-- code sửa lại
CREATE TABLE PRODUCT (
	ID INT PRIMARY KEY,
    product_name VARCHAR(255) NOT NULL,
    price DECIMAL(19, 6) NOT NULL,
    Description TEXT
);