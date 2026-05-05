-- =============================================================
-- BÀI TẬP 3
-- Họ tên: Nguyễn Võ Gia Hân
-- =============================================================

-- 1. PHÂN TÍCH LOGIC BACKEND :
-- Input: min_trust_score
-- Logic: 
--    IF min_trust_score < 0 THEN
--       min_trust_score = 0; -- Gán về mức tối thiểu hợp lệ
--       (Hoặc thông báo lỗi cho Admin để nhập lại)
--    END IF;

-- 2. CÂU LỆNH SQL THỰC THI:
-- Nghiệp vụ: Lọc tài xế AVAILABLE, điểm chuẩn, và sắp xếp đa tầng.

SELECT 
    driver_id, 
    driver_name, 
    distance_km, 
    trust_score
FROM Drivers
WHERE status = 'AVAILABLE' 
  AND trust_score >= 80 -- Thay bằng biến đã lọc nếu dùng trong code
ORDER BY 
    distance_km ASC,   -- Ưu tiên hàng đầu: Tài xế gần quán nhất
    trust_score DESC;  -- Nếu khoảng cách bằng nhau, ưu tiên người có điểm tín nhiệm cao hơn