-- 1. Giải pháp 1: Dùng OR
SELECT *
FROM Orders
WHERE reason = 'KHACH_HUY'
	OR reason = 'QUAN_DONG_CUA'
	OR reason = 'KHONG_CO_TAI_XE'
	OR reason = 'BOM_HANG';
    
-- 2. Giải pháp 2: Dùng IN
SELECT *
FROM Orders
WHERE reason IN (
    'KHACH_HUY',
    'QUAN_DONG_CUA',
    'KHONG_CO_TAI_XE',
    'BOM_HANG'
);

-- 3. Bảng so sánh:
/*
| Tiêu chí              | Dùng OR                          | Dùng IN      |
| ----------------------| -------------------------------- | ------------ |
|  Code sạch            |  Dài, lặp                        | Ngắn gọn     |
|  Mở rộng (20 giá trị) |  Rất rối                         | Dễ thêm      |
|  Hiệu năng            | Tương đương (optimizer rewrite)  | Tương đương  |
*/

/*
4. Xử lý bẫy:
if (reasons.isEmpty()) {
    return []
}
*/

 