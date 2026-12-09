FROM python:3.15.3-alpine3.25@sha256:48c53a5a356e3f955049f568808a1497e3d2fed2db1f792b6525218e3bf7d8c7

ENV REVIEWDOG_VERSION=v0.21.3

RUN wget -O - -q https://raw.githubusercontent.com/reviewdog/reviewdog/fd59714416d6d9a1c0692d872e38e7f8448df4fc/install.sh| sh -s -- -b /usr/local/bin/ ${REVIEWDOG_VERSION}
RUN apk --no-cache add git

COPY requirements.txt requirements.txt
RUN pip install -r requirements.txt

COPY entrypoint.sh /entrypoint.sh

ENTRYPOINT ["/entrypoint.sh"]
