# PHP on the command line for CI, the deploy workflow and dev/phpstan.sh: lint, unit tests, static analysis.
# One stage per version, pinned by digest (Dependabot, .github/dependabot.yml, proposes new digests):
#   docker build -q -f dev/php-cli.Dockerfile --target php-8.3 -t talkslot-php:8.3 dev
# 8.3 to 8.5 are supported (App\Platform); 7.4 and 8.2 only check that old versions get a clear message.
FROM php:8.5-cli@sha256:e33c9c494e41d56e18c4e9609b98dbdeac68682916cd7d2917582492a6e15618 AS php-8.5
FROM php:8.4-cli@sha256:150f2510d8d74a01a9dffa2fcaf1ec59050b9b8d6cf5c29ffa32b668f4fa0f01 AS php-8.4
FROM php:8.3-cli@sha256:a59cecda6bd7ba9b117d3f1047963fdd6e04f8a87012401831ef3caf44324f9a AS php-8.3
FROM php:8.2-cli@sha256:82eed64c00d19d2903de7f2ee86d37a9e960d4870947dc16c2f555594f472cbd AS php-8.2
FROM php:7.4-cli@sha256:620a6b9f4d4feef2210026172570465e9d0c1de79766418d3affd09190a7fda5 AS php-7.4
