<?php
// Reference:
// https://docs.nextcloud.com/server/stable/admin_manual/configuration_server/config_sample_php_parameters.html
$CONFIG = [
  'trashbin_retention_obligation' => 'auto,30',
  'versions_retention_obligation' => 'auto,30',

  'default_phone_region' => 'CZ',

  // using container, do not allow updating through web ui
  'upgrade.disable-web' => true,

  // memories: https://memories.gallery/system-config/
  'preview_max_x' => 1024,
  'preview_max_y' => 1024,
];
