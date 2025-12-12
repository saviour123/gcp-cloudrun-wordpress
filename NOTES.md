i download default wordpress 
create wp-config.php, import is db and file UPload to define('FS_METHOD', 'direct'); this allow wp-stateless to work. 
Add the .htaccess file to enable .htaccess support
I got free db from aiven and tidb

got gcs creds for wp-stateless

then build and push to gcr.io and gcloud deploy it.

