USE [service]
GO

/****** Object:  View [dbo].[v_fact_services_analysis]    Script Date: 12/03/2026 8:56:23 PM ******/
SET ANSI_NULLS ON
GO

SET QUOTED_IDENTIFIER ON
GO

create view [dbo].[v_fact_services_analysis] as 
select
s.service_id,
s.service_type_id,
s.client_name,
s.hours,
CONVERT(date,s.service_date,103) as service_date,
s.service_time, s.hourly_rate, s.total_revenue, s.department,
s.service_description,
b.country,
b.region
from services_data s
left join branch_data b on s.branch_id = b.branch_id
GO

