use ss13;
CREATE TABLE IF NOT EXISTS Price_Changes_Log (
    log_id INT AUTO_INCREMENT PRIMARY KEY,
    medicine_id INT NOT NULL,
    old_price DECIMAL(15, 2),
    new_price DECIMAL(15, 2),
    change_type VARCHAR(20),
    price_difference DECIMAL(15, 2),
    changed_at DATETIME DEFAULT CURRENT_TIMESTAMP
);
DELIMITER //

CREATE TRIGGER LogPriceChanges
BEFORE UPDATE ON Medicines
FOR EACH ROW
BEGIN
   
    IF NEW.unit_price <= 0 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Lỗi: Giá thuốc mới không hợp lệ';
        
    
    ELSEIF NEW.unit_price <> OLD.unit_price THEN
        
      
        IF NEW.unit_price > OLD.unit_price THEN
            INSERT INTO Price_Changes_Log (medicine_id, old_price, new_price, change_type, price_difference)
            VALUES (OLD.medicine_id, OLD.unit_price, NEW.unit_price, 'TĂNG GIÁ', (NEW.unit_price - OLD.unit_price));
            
       
        ELSEIF NEW.unit_price < OLD.unit_price THEN
            INSERT INTO Price_Changes_Log (medicine_id, old_price, new_price, change_type, price_difference)
            VALUES (OLD.medicine_id, OLD.unit_price, NEW.unit_price, 'GIẢM GIÁ', (OLD.unit_price - NEW.unit_price));
        END IF;
        
    END IF;
END //

DELIMITER ;

UPDATE Medicines SET unit_price = 120000 WHERE medicine_id = 1;


UPDATE Medicines SET unit_price = 90000 WHERE medicine_id = 1;


UPDATE Medicines SET stock_quantity = 50 WHERE medicine_id = 1;


UPDATE Medicines SET unit_price = -5000 WHERE medicine_id = 1;


SELECT * FROM Price_Changes_Log;