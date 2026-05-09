create database ss13;
   use ss13;
   UPDATE Appointments 
SET appointment_date = '2025-01-01 08:00:00' 
WHERE appointment_id = 104;
DROP TRIGGER IF EXISTS PreventPastAppointments;
DELIMITER //

CREATE TRIGGER PreventPastAppointments
BEFORE UPDATE ON Appointments
FOR EACH ROW
BEGIN
    IF NEW.appointment_date < NOW() THEN
        SIGNAL SQLSTATE '45000' 
        SET MESSAGE_TEXT = 'Lỗi: Không thể dời lịch khám về một thời điểm trong quá khứ!';
    END IF;
END //

DELIMITER ;