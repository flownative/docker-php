# Docker PHP image

[![MIT license](http://img.shields.io/badge/license-MIT-brightgreen.svg)](http://opensource.org/licenses/MIT)
[![Maintenance level: Love](https://img.shields.io/badge/maintenance-%E2%99%A1%E2%99%A1%E2%99%A1-ff69b4.svg)](https://www.flownative.com/en/products/open-source.html)
![](https://github.com/flownative/docker-beach-php/workflows/Build%20Docker%20Image/badge.svg)
![](https://github.com/flownative/docker-beach-php/workflows/Daily%20Releases/badge.svg)

A Docker image providing [PHP-FPM](https://www.php.net/). Compared to
other PHP images, this one is tailored to run without root privileges.
All processes use an unprivileged user (uid 1000). And much work has
been put into providing proper console output and meaningful messages.

## tl;dr

```bash
$ docker run flownative/php
```

![Screenshot with example log output](docs/php-log-example.png
"Example log output")

## Example usage

Here's an example of a Docker Compose configuration using this image as
a PHP-FPM container. The configuration should give you an idea of how to
integrate the image, but you'll certainly need to provide more code in
order to get it running with your specific application.

For a full-working solution tailored to Neos CMS and Neos Flow, please
have a look at [Local Beach](https://flownative.com/localbeach) instead.

```yaml
volumes:
  application:
    name: app
    driver: local

services:
  webserver:
    image: flownative/nginx:4
    ports:
      - "8080"
    volumes:
      - application:/application
    environment:
      - NGINX_PHP_FPM_HOST=app_php.local_beach

  php:
    image: flownative/php:8.5
    volumes:
      - application:/application
    environment:

```

## Configuration

### Logging

By default, the PHP logs are written to STDOUT / STDERR. That way, you
can follow logs by watching container logs with `docker logs` or using a
similar mechanism in Kubernetes or your actual platform.

### Environment variables

| Variable Name                     | Type    | Default                                | Description                                                                                                                                         |
|-----------------------------------|---------|----------------------------------------|-----------------------------------------------------------------------------------------------------------------------------------------------------|
| PHP_BASE_PATH                     | string  | /opt/flownative/php                    | Base path for PHP (read-only)                                                                                                                       |
| PHP_DATE_TIMEZONE                 | string  | UTC                                    | Default timezone ([doc](https://www.php.net/manual/en/datetime.configuration.php#ini.date.timezone))                                                                                                                       |
| PHP_ERROR_REPORTING               | string  | 2147483647                             | PHP error reporting log levels ([doc](https://www.php.net/manual/en/errorfunc.configuration.php#ini.error-reporting))                                                                                                         |
| PHP_DISPLAY_ERRORS                | string  | off                                    | Display PHP errors ([doc](https://www.php.net/manual/en/errorfunc.configuration.php#ini.display-errors))                                                                                                                     |
| PHP_ERROR_LOG                     | string  | /dev/stderr                            | Path leading to the file where PHP errors should be logged                                                                                          |
| PHP_FPM_ERROR_LOG_PATH            | string  | /opt/flownative/log/php-fpm-error.log  | Path leading to the file where PHP-FPM errors should be logged                                                                                      |
| PHP_FPM_ACCESS_LOG_PATH           | string  | /opt/flownative/log/php-fpm-access.log | Path leading to the file where PHP-FPM access should be logged                                                                                      |
| PHP_MEMORY_LIMIT                  | string  | 750M                                   | PHP memory limit ([doc](https://www.php.net/manual/en/ini.core.php#ini.memory-limit))                                                                                                                       |
| PHP_OPCACHE_PRELOAD               | string  |                                        | Path and filename of a preload script ([doc](https://www.php.net/manual/en/opcache.configuration.php#ini.opcache.preload))                                                                                                  |
| PHP_XDEBUG_ENABLE                 | boolean | false                                  | Enable or disable the Xdebug extension                                                                                                              |
| PHP_XDEBUG_MODE                   | string  | develop                                | Controls which Xdebug features are enabled, for example "develop" or "debug". See Xdebug manual for details                                         |
| PHP_XDEBUG_CONFIG                 | string  |                                        | Values assigned to this variable are propagated as XDEBUG_CONFIG. See Xdebug manual for details                                                     |
| PHP_XDEBUG_DISCOVER_CLIENT_HOST   | boolean | false                                  | If enabled, Xdebug will first try to connect to the client that made the HTTP request. See Xdebug manual for details                                |
| PHP_XDEBUG_CLIENT_HOST            | string  |                                        | Configures the IP address or hostname where Xdebug will attempt to connect to when initiating a debugging connection. See Xdebug manual for details |
| PHP_XDEBUG_MAX_NESTING_LEVEL      | integer | 512                                    | Controls the protection mechanism for infinite recursion protection. See Xdebug manual for details                                                  |
| PHP_IGBINARY_ENABLE               | boolean | false                                  | Enable or disable the igbinary extension                                                                                                            |
| PHP_EXCIMER_ENABLE                | boolean | false                                  | Enable or disable the Excimer extension                                                                                                             |
| PHP_FPM_USER                      | string  | 1000                                   | User id for running PHP (read-only)                                                                                                                 |
| PHP_FPM_GROUP                     | string  | 1000                                   | Group id for running PHP (read-only)                                                                                                                |
| PHP_FPM_PORT                      | string  | 9000                                   | Port the PHP-FPM process listens to                                                                                                                 |
| PHP_FPM_MAX_CHILDREN              | string  | 20                                     | Maximum number of children to run                                                                                                                   |
| PHP_FPM_MAX_REQUESTS              | string  | 500                                    | Number of requests after which a worker is recycled to mitigate memory leaks; set to 0 to disable                                                   |
| PHP_FPM_REQUEST_TERMINATE_TIMEOUT | string  | 0                                      | Time after which a request is forcibly terminated, e.g. "300s"; set to 0 to disable                                                                 |
| PHP_FPM_REQUEST_SLOWLOG_TIMEOUT   | string  | 0                                      | Log requests (and count them on the FPM status page) that take longer than this, e.g. "5s"; set to 0 to disable                                     |
| PHP_FPM_SLOWLOG_PATH              | string  | /opt/flownative/log/php-fpm-slow.log   | Destination file for slowlog backtraces, used when PHP_FPM_REQUEST_SLOWLOG_TIMEOUT is enabled                                                       |
| PHP_FPM_PM_MODE                   | string  | ondemand                               | Process manager mode for PHP-FPM; "static", "ondemand" or "dynamic"                                                                                 |
| PHP_SPX_ENABLE                    | boolean | false                                  | Enable or disable the SPX extension                                                                                                                 |
| PHP_SPX_KEY                       | string  | dev                                    | The secret key used for authentication                                                                                                              |
| PHP_SPX_IP_WHITELIST              | string  |                                        | The IP address white list used for authentication as a comma separated list of IP addresses†                                                        |
| PHP_SPX_IP_VAR                    | string  | REMOTE_ADDR                            | The $_SERVER key holding the client IP address used for authentication                                                                              |
| PHP_SPX_TRUSTED_PROXIES           | string  | 127.0.0.1                              | The trusted proxy list as a comma separated list of IP addresses†, ingored when `PHP_SPX_IP_VAR`is `REMOTE_ADDR`                                    |
| PHP_TIDEWAYS_ENABLE               | boolean | false                                  | Enable or disable the Tideways extension and daemon, see [Tideways](#tideways)                                                                      |
| TIDEWAYS_APIKEY                   | string  |                                        | The API key of the Tideways project, required for Tideways to collect data                                                                          |
| TIDEWAYS_SERVICE                  | string  |                                        | Name of the Tideways service requests are assigned to; if empty, Tideways uses "app" unless it detects a service                                    |
| TIDEWAYS_TRACE_SAMPLE_RATE        | integer | 25                                     | Percentage of requests executed with the Timeline Profiler; other requests are still monitored                                                      |
|                                   |         |                                        |                                                                                                                                                     |

† – `*` (match all) and subnet masks (e.g. `192.168.1.0/24`) are supported.

### Tideways

The [Tideways](https://tideways.com) extension and daemon are installed,
but only loaded and started if `PHP_TIDEWAYS_ENABLE` is set to `true`:

```yaml
services:
  php:
    image: flownative/php:8.5
    environment:
      - PHP_TIDEWAYS_ENABLE=true
      - TIDEWAYS_APIKEY=your-api-key
      - TIDEWAYS_SERVICE=app
      - TIDEWAYS_TRACE_SAMPLE_RATE=25
```

The `TIDEWAYS_*` variables are read by the extension itself and take
precedence over the corresponding settings in `php.ini`. They can be
overridden per virtual host with [FastCGI parameters of the same
name](https://support.tideways.com/documentation/setup/configuration/configure-tideways-for-each-nginx-vhost.html).

The extension sends its data to the daemon using the Unix socket
`/var/run/tideways/tidewaysd.sock`, so no port needs to be exposed. The
daemon is run by Supervisor, logs to the console and needs to be able to
reach `https://ingest.tideways.com`.

## Security aspects

This image is designed to run as a non-root container. Using an
unprivileged user generally improves the security of an image, but may
have a few side-effects, especially when you try to debug something by
logging in to the container using `docker exec`.

When you are running this image with Docker or in a Kubernetes context,
you can take advantage of the non-root approach by disallowing privilege
escalation:

```yaml
$ docker run flownative/php:8.5 --security-opt=no-new-privileges
```

When you exec into this container running bash, you will notice your
prompt claiming "I have no name!". That's nothing to worry about: The
container runs as a user with uid 1000, but in fact that user does not
even exist.

```
$ docker run -ti --name php --rm flownative/php:8.5 bash
I have no name!@5a0adf17e426:/$ whoami
whoami: cannot find name for user ID 1000
```

## Building this image

Build this image with `docker build`. You need to specify the desired
version for some of the tools as build arguments:

```bash
docker build \
    --build-arg PHP_VERSION=8.5.0 \
    -t flownative/php:latest .
```

Check the latest stable release on [php.net](https://www.php.net).

## Testing this image

The workflow `.github/workflows/docker.test.yaml` builds the image for
every supported PHP version on each push and pull request and runs
`tests/image-formats.php` inside it. The script checks that GD, Imagick
and vips can read, manipulate and write JPEG, PNG, GIF, WebP, AVIF and
HEIC images, can read SVG, TIFF and the first page of a PDF, keep
transparency when writing PNG, GIF, WebP, AVIF and HEIC, and keep the frames of
an animated GIF when writing GIF and WebP. A library without any API for
a format, such as GD built without AVIF support, is reported as skipped.
Any other failure, or a format which no library can read or write, fails
the run. The results appear in the job summary and the generated images
are uploaded as a build artifact.

To run the test against a local image:

```bash
docker run --rm \
    --volume "$(pwd)/tests:/tests:ro" \
    flownative/php:8.5 \
    php /tests/image-formats.php
```

Pass `--output-dir=/some/path` (a writable volume) to keep the generated
images and a Markdown summary of the results.

### Findings for the current image

As of October 2026 the test reports these gaps:

- AVIF can be read but not written. ImageMagick and libvips both rely on
  libheif, which is installed with decoder plugins only. Installing
  `libheif-plugin-aomenc` as a runtime package of the imagick or vips
  extension gives both an AV1 encoder. GD would additionally need
  `libavif-dev` at build time and `--with-avif` in the configure call.
- Imagick reads SVG through the coder from `libmagickcore-7.q16-10-extra`,
  which Debian builds without librsvg. libvips renders SVG through
  librsvg.
- Imagick cannot read PDF because Ghostscript is not installed, although
  the ImageMagick policy explicitly allows the PDF coder. The check is
  reported as skipped in that case; images built on top of this one, such
  as docker-beach-php, install Ghostscript. libvips renders PDF pages
  through poppler.
- GD has no API for SVG, HEIC, TIFF or PDF and reads only the first frame
  of an animated GIF. Imagick and libvips handle all of these, including
  writing animated GIF and WebP.
- GD writes a transparent GIF only for the colour declared with
  `imagecolortransparent()`, and `imagewebp()` rejects palette images, so
  a transparent palette PNG has to go through `imagepalettetotruecolor()`
  before it can be converted to WebP.
- The imagick extension reports `@PACKAGE_VERSION@` as its version
  because it is built from a GitHub source archive instead of the PECL
  release.

## Maintenance

The Flownative images are built through Github Workflows. A new release
build is triggered whenever a new Git tag is pushed to this repository.
As usual, the tag must follow the syntax "v1.2.3+4". Note that the tag
is used for the code of this repository and has nothing to do with an
actual PHP version.

### New PHP versions

In order to produce images for a new PHP version, update the
`PHP_VERSION` constants found in `.github/workflows/docker.build.yaml`,
commit the result and push it along with a new tag. Note that, because
you did not fix a bug or add a feature of the actual image code, you
should only raise the build version number (ie. v1.2.0+1 becomes
v1.2.0+2). The Github workflow will build images for all supported PHP
branches, tag them and push them to the container registries at Github,
Google and Docker Hub.

### Nightly builds

Each night, the images for the most recent version of each branch will
be rebuilt using the latest Flownative base image (`flownative/base`).

### Trigger

Whenever new images were built, a custom event is triggered which in
turn triggers builds of the `flownative/beach-php` image, which is
derived from this one.

### Building without GitHub Actions

If GitHub Actions is not available, `bin/build-and-push.sh` builds the
images on a workstation the way the build workflow does: from the latest
release tag, for `linux/amd64` and `linux/arm64`, with the same tags
and labels, and with the PHP versions taken from
`.github/workflows/docker.build.yaml` on `main`, like on GitHub. It
reads the registry build cache of the workflow, but does not write it.

```bash
docker login
docker login harbor.flownative.io

bin/build-and-push.sh                   # show what would be built
bin/build-and-push.sh --push            # build and push all versions
bin/build-and-push.sh --push --php 8.4  # only one version
```

`--build` builds without pushing, `--ref <tag>` builds another tag, and
`--no-cache` builds from scratch. See `bin/build-and-push.sh --help`.

The script does not trigger the builds of the derived images. Run the
script of the same name in `docker-beach-php` (and afterwards
`docker-beach-php-k8s`) and in `docker-composer` once the images are
pushed.
