-- Compte lecture seule pour Grafana (tableaux de bord) : ne peut rien modifier dans la base
CREATE USER IF NOT EXISTS 'grafana'@'%' IDENTIFIED BY 'grafana_read';
GRANT SELECT ON queen_db.* TO 'grafana'@'%';
