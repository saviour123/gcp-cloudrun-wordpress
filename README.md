# gcp-cloudrun-wordpress
The code needed to run wordpress on gcp


## Download wordpress latest version from wordpress.com


## Setup wordpress Config

make a copy of wp-config.php
```bash
cp wp-config.php wp-config.php.example
```

add 

The important section is the one below.

```php
// ** MySQL settings - You can get this info from your web host ** //
define('DB_NAME', getenv('DB_NAME'));		// The name of the database for WordPress
define('DB_USER', getenv('DB_USER')); 	// MySQL database username
define('DB_PASSWORD', getenv('DB_PASSWORD')); 	// MySQL database password
define('DB_HOST', getenv('DB_HOST')); 	// MySQL hostname
```

## Add plugins locally.

Plugins or themes must be added locally, then we build it with docker and push to gcr.io

- wp-stateless

add define('FS_METHOD', 'direct'); to wp-config.php

## htaccess config

Add the .htaccess file to enable .htaccess support

```php
# BEGIN WordPress
<IfModule mod_rewrite.c>
RewriteEngine On
RewriteRule .* - [E=HTTP_AUTHORIZATION:%{HTTP:Authorization}]
RewriteBase /
RewriteRule ^index\.php$ - [L]
RewriteCond %{REQUEST_FILENAME} !-f
RewriteCond %{REQUEST_FILENAME} !-d
RewriteRule . /index.php [L]
</IfModule>
# END WordPress
```

## Database

I got free mysel db from aiven and tidb

## Setup gcs credentials

```bash
bash setup-wp-stateless.sh
```

## Deploy

# Build and push Docker image
docker buildx build --platform linux/amd64 --push -t gcr.io/<PROJECT_ID>/wordpressgcr:latest .

## Deploy to Cloud Run with environment variables and service account

```bash
gcloud run deploy wordpress \
  --region europe-west1 \
  --platform managed \
  --image gcr.io/<PROJECT_ID>/wordpressgcr:latest \
  --port 80 \
  --allow-unauthenticated \
  --service-account wordpress-media-storage@<PROJECT_ID>.iam.gserviceaccount.com \
  --set-env-vars "DB_HOST=dbhost_and_port:17860" \
  --set-env-vars "DB_NAME=db_name" \
  --set-env-vars "DB_USER=dbuser" \
  --set-env-vars "DB_PASSWORD=dbpassword" 
```

or use the deploy.sh script

```bash
bash deploy.sh
```

## Finally from google cloud run

get the url and go setup wp-stateless with your gcs credentials

