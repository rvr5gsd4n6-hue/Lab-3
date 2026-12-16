SELECT
    tc.constraint_name,
    tc.table_name,
    kcu.column_name,
    ccu.table_name AS foreign_table,
    ccu.column_name AS foreign_column
FROM information_schema.table_constraints tc
JOIN information_schema.key_column_usage kcu
    ON tc.constraint_name = kcu.constraint_name
JOIN information_schema.constraint_column_usage ccu
    ON ccu.constraint_name = tc.constraint_name
WHERE tc.constraint_type = 'FOREIGN KEY'
  AND tc.table_name = 'Teaching_Load';

  ALTER TABLE public."Teaching_Load"
DROP CONSTRAINT "fk_teaching_load_disciplines";

INSERT INTO public."Teaching_Load"
("teacher_id", "discipline_id", "hourly_rate", "hourly_pay")
VALUES
(99, 9999, 100, 100);

INSERT INTO public."Disciplines"
("name", "description", "year_introduced")
VALUES
('Test Discipline', 'Test record', 2026);

SELECT 
*
FROM public."Disciplines" d
LEFT JOIN public."Teaching_Load" tl
    ON d."discipline_id" = tl."discipline_id";

SELECT 
*
FROM public."Disciplines" d
RIGHT JOIN public."Teaching_Load" tl
    ON d."discipline_id" = tl."discipline_id";

SELECT
    d."discipline_id",
    d."name",
    tl."teacher_id",
    tl."hourly_rate",
    tl."hourly_pay"
FROM public."Disciplines" d
FULL JOIN public."Teaching_Load" tl
    ON d."discipline_id" = tl."discipline_id"
ORDER BY COALESCE(d."discipline_id", tl."discipline_id");

DELETE FROM public."Teaching_Load"
WHERE "teacher_id" = 99
  AND "discipline_id" = 9999;

  DELETE FROM public."Disciplines"
WHERE "name" = 'Test Discipline';

ALTER TABLE public."Teaching_Load"
ADD CONSTRAINT "fk_teaching_load_disciplines"
FOREIGN KEY ("discipline_id")
REFERENCES public."Disciplines" ("discipline_id")
ON UPDATE CASCADE
ON DELETE CASCADE;

INSERT INTO public."Disciplines"
("name", "description", "year_introduced")
VALUES
('Test Discipline', 'Test record', 2026);

ALTER TABLE public."Teaching_Load"
DROP CONSTRAINT "fk_teaching_load_disciplines";

INSERT INTO public."Teaching_Load"
("teacher_id", "discipline_id", "hourly_rate", "hourly_pay")
VALUES
(99, 9999, 100, 100);