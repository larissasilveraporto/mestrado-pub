FROM pandoc/core as uerj

RUN apk --no-cache add \
	curl \
	perl

ENV PATH="/usr/local/texlive/texdir/bin/x86_64-linuxmusl:${PATH}"
WORKDIR /root

COPY install-texlive.sh /root/install-texlive.sh

RUN /root/install-texlive.sh

COPY install-tex-packages.sh /root/install-tex-packages.sh
RUN /root/install-tex-packages.sh

RUN rm -f /root/install-texlive.sh \
	/root/install-tex-packages.sh

WORKDIR /data
