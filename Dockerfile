FROM alpine:3.25@sha256:deacde40308b959536d03736c06b3d40e090189155a25fe244ec5c606cf9dc2e

COPY etc/postfix/main.cf /etc/postfix/main.cf
COPY postfix /

RUN apk add --no-cache \
      'postfix-pcre>3.4.0' \
      'postfix>3.4.0' \
      ca-certificates \
      cyrus-sasl \
      postfix-policyd-spf-perl \
      ripgrep \
      && touch /etc/aliases /etc/postfix/virtual_alias /etc/postfix/blacklisted_domains \
         /etc/postfix/virtual /etc/postfix/sender_canonical /etc/postfix/sender_access \
         /etc/postfix/header_checks /etc/postfix/second_header_checks \
      && postmap /etc/postfix/virtual_alias \
      && postmap /etc/postfix/blacklisted_domains \
      && postmap /etc/postfix/virtual \
      && newaliases

EXPOSE 25

CMD ["/postfix"]
