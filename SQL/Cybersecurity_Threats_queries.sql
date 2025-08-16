-- Q1: Show the first 10 records of the dataset.

SELECT top 10 * FROM dbo.Cybersecurity_Threats

-- Q2: How many attacks different countries faced?

select distinct country, count(*) [Total number of attacks]
from dbo.Cybersecurity_Threats
group by country
order by count(*) desc

-- Q3: Rank countries based on the total number of attacks they suffered.

select country, count(*) [Total number of attacks],
rank() over (order by count(*) desc) [Rank]
from dbo.Cybersecurity_Threats
group by country

-- Q4: Rank countries based on the total financial loss suffered (in million $).

select country, sum([Financial Loss (in Million $)]) [Total Financial loss (in Million $)],
rank() over (order by sum([Financial Loss (in Million $)]) desc) [Rank]
from dbo.Cybersecurity_Threats
group by country

-- Q5: What are the distinct types of cyberattacks recorded in the dataset?

select distinct [Attack Type] from Cybersecurity_Threats

-- Q6: For each country, what is the number of attacks and total financial loss per attack type? 
-- Rank attack types within each country based on financial loss suffered.

select country, [Attack Type], count(*)[Total number of attacks],
sum([Financial Loss (in Million $)]) [Loss Suffered],
rank() over (partition by country order by sum([Financial Loss (in Million $)]) desc) [Rank(basis on loss suffered)]
from dbo.Cybersecurity_Threats
group by country, [Attack Type]
order by country

-- Q7: What is the average incident resolution time (in hours) for each country?

select country, avg([Incident Resolution Time (in Hours)]) [Average Incident Resolution Time(in Hours)]
from dbo.Cybersecurity_Threats
group by country
order by avg([Incident Resolution Time (in Hours)]), country

-- Q8: What is the average resolution time per country per year, along with the number of attacks?

select country, [year],
avg([Incident Resolution Time (in Hours)]) [Average Incident Resolution Time(in Hours)],
count(*) [Total number of attacks]
from dbo.Cybersecurity_Threats
group by country,[year]
order by country, [year]

-- Q9: What is the average resolution time for different combinations of attack types and defense mechanisms used?

select [Attack Type],[Defense Mechanism Used],
avg([Incident Resolution Time (in Hours)]) [Average Incident Resolution Time(in Hours)]
from dbo.Cybersecurity_Threats
group by [Attack Type],[Defense Mechanism Used]

-- Q10: What is the average resolution time for each defense mechanism used?

select [Defense Mechanism Used],
avg([Incident Resolution Time (in Hours)]) [Average Incident Resolution Time(in Hours)]
from dbo.Cybersecurity_Threats
group by [Defense Mechanism Used]


-- Q11: For each industry, which attack types are most common? 
-- Rank attack types within each industry by total number of attacks.

select  [target industry], [attack type],count(*) [Total attacks],
dense_rank() over (partition by [target industry] order by count(*) desc) [Rank(basis on loss suffered)]
from dbo.Cybersecurity_Threats
group by [attack type],[target industry]
order by [target industry],count(*) desc


-- Q12: Within each country, which security vulnerabilities were most frequently exploited? 
-- Rank vulnerabilities per country by number of attacks.

select country, [security vulnerability type],count(*) [Total attacks],
dense_rank() over (partition by country order by count(*) desc) [Rank]
from dbo.Cybersecurity_Threats
group by country, [security vulnerability type]
order by country


-- Q13: What are the top reasons (vulnerabilities) for cyberattacks in each country?

select country, [security vulnerability type] from
(select country, [security vulnerability type],count(*) [Total attacks],
dense_rank() over (partition by country order by count(*) desc) [Rank]
from dbo.Cybersecurity_Threats
group by country, [security vulnerability type]
) x
where Rank = 1

-- Q14: What are the year-over-year trends in attack counts for each country and attack type? 
-- Show growth compared to the previous year.

select country, [year], [attack type], count(*) [Total Attacks],
       lag(count(*)) over (partition by country, [attack type] order by [year]) as Prev_Year_Attacks,
       (count(*) - lag(count(*)) over (partition by country, [attack type] order by [year])) as Growth
from dbo.Cybersecurity_Threats
group by country, [year], [attack type]
order by country, [attack type], [year]


-- Q15: Is there a correlation between average resolution time and average financial loss by country?

select country,
       avg([Incident Resolution Time (in Hours)]) as Avg_Resolution_Hours,
       avg([Financial Loss (in Million $)]) as Avg_Financial_Loss
from dbo.Cybersecurity_Threats
group by country
order by Avg_Financial_Loss desc

-- Q16: What are the top 3 attack types per country, ranked by total number of attacks?

select country, [Attack Type], Total_Attacks, Rank
from (
    select country, [Attack Type], count(*) as Total_Attacks,
           dense_rank() over (partition by country order by count(*) desc) as Rank
    from dbo.Cybersecurity_Threats
    group by country, [Attack Type]
) x
where Rank <= 3
order by country, Rank


-- Q17: Create a composite "risk score" for each country (calculated as Frequency × Financial Loss). 
-- Rank countries based on their risk score.

select country,
       count(*) as Total_Attacks,
       sum([Financial Loss (in Million $)]) as Total_Loss,
       count(*) * sum([Financial Loss (in Million $)]) as Risk_Score,
       rank() over (order by count(*) * sum([Financial Loss (in Million $)]) desc) as Risk_Rank
from dbo.Cybersecurity_Threats
group by country
