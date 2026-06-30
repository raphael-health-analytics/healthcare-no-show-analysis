

-- Overall No-show Rate
SELECT 
	COUNT(*) AS Total_Appointments,
    SUM(
        CASE 
            WHEN `No-show` = 'YES' 
            THEN 1 ELSE 0 
        END
        ) AS No_Show_Count,
    ROUND(
		SUM(
            CASE 
                WHEN `No-show` = 'Yes' 
                THEN 1 ELSE 0 
            END
            ) * 100.0
        /COUNT(*), 2
        ) AS No_Show_Rate_Percent
FROM appointments;


-- No-show Rate by Age Group
SELECT 
	Age_Group,
    COUNT(*) AS Total_Appointments,
    SUM(
		CASE 
			WHEN `No-show` = 'Yes' THEN 1 
            ELSE 0
        END)AS No_Show_Count,
        ROUND(
			SUM(
				CASE 
					WHEN `No-show` = 'Yes' THEN 1
                    ELSE 0
				END
                ) *100.0 / COUNT(*), 2
            ) AS No_Show_Percent
FROM appointments
GROUP BY Age_Group
ORDER BY No_Show_Percent DESC;


-- No-show Rate by Gender
SELECT 
	Gender,
    COUNT(*) AS Total_Appointments,
    SUM(
		CASE
			WHEN `No-show` = 'Yes' THEN 1 
            ELSE 0
		END
    ) AS No_Show_Count,
    ROUND(
		SUM(
		CASE
			WHEN `No-show` = 'Yes' THEN 1 
            ELSE 0
		END
    ) * 100.0 / COUNT(*), 2
    ) AS No_Show_Count_Percent
FROM appointments
GROUP BY Gender;


-- No-show Rate by Waiting Group
SELECT
	Waiting_Group,
    COUNT(*) AS Total_appointments,
    SUM(
		CASE
			WHEN `No-show` = 'Yes' THEN 1
            ELSE 0
		END
	    ) AS No_Show_Count,
    ROUND(
		SUM(
			CASE 
				WHEN `No-show` = 'Yes' THEN 1
                ELSE 0
			END
            ) *100.0 / COUNT(*), 2
        ) AS No_Show_Percent
FROM appointments
GROUP BY Waiting_Group
ORDER BY No_Show_Percent DESC;


-- No-show Rate by SMS Status
SELECT 
    SMS_received,
    COUNT(*) AS Total_Appointments,
    SUM(
		CASE 
			WHEN `No-show` = 'Yes' THEN 1
            ELSE 0
		END 
		) AS No_Show_Count,
    ROUND(
		SUM(
			CASE
				WHEN `No-show` = 'Yes' THEN 1
                ELSE 0
			END
            ) *100.0 / COUNT(*), 2
        ) AS No_Show_Percent
FROM appointments
GROUP BY SMS_received
ORDER BY No_Show_Percent DESC;


-- Top 5 Neighbourhoods by No-show Rate
SELECT 
	Neighbourhood,
	COUNT(*) AS Total_Appointments,
    SUM(
		CASE
			WHEN `No-show` = 'Yes' THEN 1
            ELSE 0
		END) AS No_Show_Count,
    ROUND(
		SUM(
			CASE
				WHEN `No-show` = 'YES' THEN 1
                ELSE 0
			END
            ) *100.0 / COUNT(*), 2
        ) AS No_Show_Percent
FROM appointments
GROUP BY Neighbourhood
HAVING COUNT(*) >= 500
ORDER BY No_Show_Percent DESC
LIMIT 5;
