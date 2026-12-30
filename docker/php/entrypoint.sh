#!/bin/sh
set -eu

DRUPAL_ROOT="/var/www/html/web"
DEFAULT_SETTINGS="$DRUPAL_ROOT/sites/default/default.settings.php"
SETTINGS="$DRUPAL_ROOT/sites/default/settings.php"
FILES_DIR="$DRUPAL_ROOT/sites/default/files"

echo "Preparing Drupal directories..."

mkdir -p "$FILES_DIR"

if [ ! -f "$SETTINGS" ] && [ -f "$DEFAULT_SETTINGS" ]; then
    cp "$DEFAULT_SETTINGS" "$SETTINGS"
    chown www-data:www-data "$SETTINGS"
    chmod 664 "$SETTINGS"
    echo "Created writable Drupal settings.php"
fi

chown -R www-data:www-data "$FILES_DIR"

if [ -f "$SETTINGS" ]; then
    chown www-data:www-data "$SETTINGS"
fi

chmod 775 "$FILES_DIR"

echo "Drupal filesystem preparation complete."

exec "$@"
