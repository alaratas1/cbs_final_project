-- 1) Arazi örtüsü (CLC) sınıfına göre rapor sayısı ve ortalama kalite skoru
SELECT
  l.clc_code,
  l.label_group,
  COUNT(r.report_id) AS report_count,
  ROUND(AVG(r.quality_score), 2) AS avg_quality
FROM land_cover_unit l
LEFT JOIN report r ON l.clc_id = r.clc_id
GROUP BY l.clc_code, l.label_group
ORDER BY report_count DESC;

-- 2) Moderasyon kararlarının rol bazlı dağılımı
SELECT
  reviewer_role,
  decision,
  COUNT(*) AS decision_count
FROM moderation_action
GROUP BY reviewer_role, decision
ORDER BY reviewer_role, decision_count DESC;

-- 3) Grid hücresi bazında mekânsal yoğunluk (ST_Contains ile doğrulama)
SELECT
  g.cell_code,
  g.area_km2,
  COUNT(r.report_id) AS points_inside
FROM grid_cell g
LEFT JOIN report r ON ST_Contains(g.geom, r.geom)
GROUP BY g.grid_id, g.cell_code, g.area_km2
ORDER BY points_inside DESC
LIMIT 10;

-- 4) Katılımcı rolüne göre onaylanan ve yüksek kaliteli (score >= 4) raporlar
SELECT
  c.role_type,
  COUNT(r.report_id) AS total_reports,
  COUNT(*) FILTER (WHERE r.quality_score >= 4) AS high_quality_reports,
  COUNT(*) FILTER (WHERE m.decision = 'approved') AS approved_reports
FROM contributor c
JOIN report r ON c.contributor_id = r.contributor_id
LEFT JOIN moderation_action m ON r.report_id = m.report_id
GROUP BY c.role_type
ORDER BY total_reports DESC;

-- 5) Aylık rapor hacmi ve ortalama kalite skoru (zamansal trend)
SELECT
  TO_CHAR(created_at, 'YYYY-MM') AS report_month,
  COUNT(*) AS monthly_reports,
  ROUND(AVG(quality_score), 2) AS avg_quality
FROM report
GROUP BY TO_CHAR(created_at, 'YYYY-MM')
ORDER BY report_month;