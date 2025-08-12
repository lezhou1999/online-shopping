function Build { mvn -q -DskipTests clean package }
function Up { docker compose up --build -d }
function Down { docker compose down -v }
function Logs { docker compose logs -f --tail=200 }
