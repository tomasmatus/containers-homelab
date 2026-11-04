#!/bin/bash

set -ue -o pipefail

OCC=/var/www/html/occ

POST_INSTALL_HOOKS_DIR=/docker-entrypoint-hooks.d/post-installation
NC_CONF_DIR=/var/www/html/config

# Copy the nextcloud config
cp ${POST_INSTALL_HOOKS_DIR}/custom.config.php ${NC_CONF_DIR}

# Pre-install apps
LIST_OF_APPS=(
    "dashboard"
    "files"
    "memories"
    "previewgenerator"
    "activity"
    "contacts"
    "calendar"
    "notes"
    "tasks"
)

# Read installed apps and install what is missing from the ${LIST_OF_APPS}
INSTALLED_JSON="$(${OCC} app:list --output=plain)"
for app in ${LIST_OF_APPS[@]}; do
    if ! echo ${INSTALLED_JSON} | grep -q ${app}; then
        ${OCC} app:install --verbose "${app}"
    else
        echo App ${app} already installed, skipping.
    fi
done

# Set background jobs to use cron
# Ensure the systemd timer is active on the host
# https://docs.nextcloud.com/server/stable/admin_manual/occ_system.html#background-jobs
${OCC} background:cron

# First time index photos for memories
${OCC} memories:places-setup
${OCC} memories:index
# And previewgenerator first run
${OCC} preview:generate-all

# Enable eurooffice
${OCC} app:enable eurooffice
