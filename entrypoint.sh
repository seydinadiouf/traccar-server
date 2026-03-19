#!/bin/sh
set -e

CONFIG=/opt/traccar/conf/traccar.xml

# Set web port from Railway PORT env var
sed -i "s|__PORT__|${PORT:-8082}|g" "$CONFIG"

# Database configuration
if [ -n "$DATABASE_URL" ]; then
  # Railway provides postgres://user:pass@host:port/db
  # Traccar needs jdbc:postgresql://host:port/db
  DB_USER_PASS=$(echo "$DATABASE_URL" | sed 's|^postgres://||' | sed 's|^postgresql://||' | cut -d'@' -f1)
  JDBC_HOST=$(echo "$DATABASE_URL" | sed 's|^postgres://||' | sed 's|^postgresql://||' | cut -d'@' -f2)
  JDBC_USER=$(echo "$DB_USER_PASS" | cut -d':' -f1)
  JDBC_PASS=$(echo "$DB_USER_PASS" | cut -d':' -f2)
  JDBC_URL="jdbc:postgresql://${JDBC_HOST}"

  sed -i "s|__DB_DRIVER__|org.postgresql.Driver|g" "$CONFIG"
  sed -i "s|__DB_URL__|${JDBC_URL}|g" "$CONFIG"
  sed -i "s|__DB_USER__|${JDBC_USER}|g" "$CONFIG"
  sed -i "s|__DB_PASSWORD__|${JDBC_PASS}|g" "$CONFIG"
else
  # H2 embedded database (default)
  sed -i "s|__DB_DRIVER__|org.h2.Driver|g" "$CONFIG"
  sed -i "s|__DB_URL__|jdbc:h2:/opt/traccar/data/database|g" "$CONFIG"
  sed -i "s|__DB_USER__|sa|g" "$CONFIG"
  sed -i "s|__DB_PASSWORD__||g" "$CONFIG"
fi

echo "Starting Traccar on port ${PORT:-8082}..."
exec java -Xms512m -Xmx512m -Djava.net.preferIPv4Stack=true -jar /opt/traccar/tracker-server.jar /opt/traccar/conf/traccar.xml
