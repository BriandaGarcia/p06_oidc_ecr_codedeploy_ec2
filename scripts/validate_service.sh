#!/bin/bash
# Este sleep es INTENCIONAL.
# Sin el, el despliegue es tan rapido (~2 min con WITHOUT_TRAFFIC_CONTROL) que la
# alarma 5xx (~2.5-3 min) llega DESPUES de que el deploy haga Succeeded, y la
# version de prueba queda como "ultima exitosa" (no hay rollback).
set -e
sleep 300

# Validacion real (opcional): la app debe seguir respondiendo 200 en /api/health.
curl -fsS http://127.0.0 >/dev/null

echo "validate_service: OK"
