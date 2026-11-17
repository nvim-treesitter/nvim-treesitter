FROM foo
RUN bar
#   ^ @bash
FROM haha
#     ^ !@bash
RUN \
  baz
# ^ @bash

COPY apt apt
#     ^ !@bash

CMD echo hello
#   ^ @bash
ENTRYPOINT exec app
#          ^ @bash
HEALTHCHECK CMD curl -f http://localhost/
#               ^ @bash
