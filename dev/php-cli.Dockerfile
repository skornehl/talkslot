# PHP on the command line for CI, the deploy workflow and dev/phpstan.sh: lint, unit tests, static analysis.
# One stage per version, pinned by digest (Dependabot, .github/dependabot.yml, proposes new digests):
#   docker build -q -f dev/php-cli.Dockerfile --target php-8.3 -t talkslot-php:8.3 dev
# 8.3 to 8.5 are supported (App\Platform); 7.4 and 8.2 only check that old versions get a clear message.
FROM php:8.5-cli@sha256:e33c9c494e41d56e18c4e9609b98dbdeac68682916cd7d2917582492a6e15618 AS php-8.5
FROM php:8.4-cli@sha256:d651ca5519da2540f5c7c90488f6e6296a8a768abe6d379a6f53b73d5c413b89 AS php-8.4
FROM php:8.3-cli@sha256:19b402dd653a148ab6f93d2d7e001d17dab084563d6236c357539e105947e6be AS php-8.3
FROM php:8.2-cli@sha256:c920cf7866c427c21c203fb0e7b1b7996554761bd1c34e5ea646054723df2abb AS php-8.2
FROM php:7.4-cli@sha256:620a6b9f4d4feef2210026172570465e9d0c1de79766418d3affd09190a7fda5 AS php-7.4
