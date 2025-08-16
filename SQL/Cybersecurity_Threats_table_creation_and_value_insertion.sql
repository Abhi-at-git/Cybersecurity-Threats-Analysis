CREATE TABLE dbo.Cybersecurity_Threats (
    [Country] NVARCHAR(100) NULL,
    [Year] INT NULL,
    [Attack Type] NVARCHAR(100) NULL,
    [Target Industry] NVARCHAR(100) NULL,
    [Financial Loss (in Million $)] DECIMAL(10,2) NULL,
    [Number of Affected Users] INT NULL,
    [Attack Source] NVARCHAR(100) NULL,
    [Security Vulnerability Type] NVARCHAR(100) NULL,
    [Defense Mechanism Used] NVARCHAR(100) NULL,
    [Incident Resolution Time (in Hours)] INT NULL
);



BULK INSERT dbo.Cybersecurity_Threats
FROM 'C:\SQL Projects\Cyber Security\Global_Cybersecurity_Threats_2015-2024.csv'
WITH (
    FIRSTROW = 2,                 -- Skip header row
    FIELDTERMINATOR = ',',        -- Comma separator
    ROWTERMINATOR = '0x0a',       -- Line feed
    TABLOCK,
    CODEPAGE = '65001'            -- UTF-8 encoding (avoids special char issues)
);

SELECT top 10 * FROM dbo.Cybersecurity_Threats

