SELECT
    schools.name,
    schools.city,
    graduation_rates.graduated,
    expenditures.per_pupil_expenditure
FROM schools
JOIN graduation_rates ON schools.id = graduation_rates.school_id
JOIN districts ON schools.district_id = districts.id
JOIN expenditures ON districts.id = expenditures.district_id
WHERE schools.type = 'Public School'
  AND graduation_rates.graduated < 80
  AND expenditures.per_pupil_expenditure < (SELECT AVG(per_pupil_expenditure) FROM expenditures)
ORDER BY graduation_rates.graduated ASC, expenditures.per_pupil_expenditure ASC;
