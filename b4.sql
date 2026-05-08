DROP PROCEDURE IF EXISTS GetPatientDebt;

DELIMITER //

CREATE PROCEDURE GetPatientDebt(
    IN p_patient_id INT,
    IN p_phone VARCHAR(15),
    OUT p_total_debt DECIMAL(15,2),
    OUT p_status_message VARCHAR(255)
)
BEGIN
    IF p_patient_id IS NULL AND p_phone IS NULL THEN
        SET p_total_debt = 0;
        SET p_status_message = 'Lỗi: Vui lòng nhập ID hoặc Số điện thoại để tra cứu';
    ELSE
        SELECT total_debt INTO p_total_debt
        FROM Patients
        WHERE (p_patient_id IS NOT NULL AND id = p_patient_id)
           OR (p_patient_id IS NULL AND p_phone IS NOT NULL AND phone = p_phone)
        LIMIT 1;

        IF p_total_debt IS NULL THEN
            SET p_total_debt = 0;
            SET p_status_message = 'Thông báo: Không tìm thấy thông tin bệnh nhân';
        ELSE
            SET p_status_message = 'Truy xuất dữ liệu thành công';
        END IF;
    END IF;
END //

DELIMITER ;