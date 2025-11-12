FROM mcr.microsoft.com/devcontainers/base:noble

# Install pandoc and a minimal TeX toolchain for PDF generation
RUN apt-get update \
 && apt-get install -y --no-install-recommends \
    pandoc \
    texlive-xetex \
    texlive-fonts-recommended \
    texlive-latex-extra \
 && apt-get clean \
 && rm -rf /var/lib/apt/lists/*


ENV DEBIAN_FRONTEND=noninteractive

# Install pandoc, LaTeX (xelatex) and biber + some useful tools/fonts
RUN apt-get update \
 && apt-get install -y --no-install-recommends \
    ca-certificates \
    curl \
    git \
    make \
    pandoc \
    pandoc-citeproc \
    biber \
    xz-utils \
    fonts-lmodern \
    fonts-dejavu-core \
    texlive-xetex \
    texlive-latex-recommended \
    texlive-latex-extra \
    texlive-fonts-recommended \
 && apt-get clean \
 && rm -rf /var/lib/apt/lists/*

SHELL ["/bin/bash", "-lc"]

CMD ["sleep", "infinity"]
