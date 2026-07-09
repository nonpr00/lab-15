# Citus Cluster - Script de Inicialización
# antes: docker-compose -f docker-compose-citus.yml up -d

# 15 segundos para que los contenedores inicien
sleep 15

echo "Registraremos workers en el coordinator..."
docker exec -e PGPASSWORD=postgres citus_coordinator \
  psql -U postgres -d news_analysis_pg -c "
SELECT citus_add_node('citus_worker1', 5432);
SELECT citus_add_node('citus_worker2', 5432);
SELECT nodename, nodeport, isactive FROM pg_dist_node;
"

echo " Citus inicializado exitosamente!"
# Coordinator disponible en: localhost:5432"
# Usuario: postgres / Password: postgres"
# Base de datos: news_analysis_pg"