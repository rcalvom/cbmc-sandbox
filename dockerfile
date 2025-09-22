FROM ubuntu:22.04

ENV DEBIAN_FRONTEND=noninteractive

RUN apt-get update && \
	apt-get install -y --no-install-recommends \
		cbmc \
		zsh \
        make \
		python3.10 \
		python3-pip \
	&& rm -rf /var/lib/apt/lists/*

# Use python3 -m pip to ensure the pip executable from the installed Python is used
RUN python3 -m pip install --no-cache-dir cbmc-viewer
