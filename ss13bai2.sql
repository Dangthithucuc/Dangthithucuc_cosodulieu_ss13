use ss13;
UPDATE Appointments 
SET status = 'Completed' 
WHERE appointment_id = 104;
DROP TRIGGER IF EXISTS PreventStatusRevert;
DELIMITER //

CREATE TRIGGER PreventStatusRevert
BEFORE UPDATE ON Appointments
FOR EACH ROW
BEGIN
    
    IF OLD.status = 'Completed' THEN
        SIGNAL SQLSTATE '45000' 
        SET MESSAGE_TEXT = 'Lỗi: Lịch khám đã hoàn thành (Completed), không được phép chỉnh sửa dữ liệu!';
    END IF;
END //

DELIMITER ;