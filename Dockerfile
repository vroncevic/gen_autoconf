# Copyright 2020 - 2027 Vladimir Roncevic <elektron.ronca@gmail.com>
#
# Licensed under the Apache License, Version 2.0 (the "License");
# you may not use this file except in compliance with the License.
# You may obtain a copy of the License at
#
#    http://www.apache.org/licenses/LICENSE-2.0
#
# Unless required by applicable law or agreed to in writing, software
# distributed under the License is distributed on an "AS IS" BASIS,
# WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
# See the License for the specific language governing permissions and
# limitations under the License.
#

FROM debian:12
RUN apt-get update
RUN DEBIAN_FRONTEND=noninteractive \
    apt-get install -yq --no-install-recommends \
    vim \
    nano \
    tree \
    htop \
    unzip \
    ca-certificates \
    openssl \
    python3 \
    python3-dev \
    python3-wheel \
    libyaml-dev \
    binutils \
    make \
    csh \ 
    g++ \
    sed \
    gawk \
    wget \
    autoconf \
    automake \
    autotools-dev

RUN wget https://bootstrap.pypa.io/get-pip.py
RUN python3 get-pip.py
RUN python3 -m pip install --upgrade pip setuptools packaging build
RUN rm -f get-pip.py
COPY requirements.txt /
RUN pip3 install -r requirements.txt
RUN rm -f requirements.txt
RUN mkdir /gen_autoconf/
COPY gen_autoconf /gen_autoconf/
COPY README.md /
COPY LICENSE /
COPY MANIFEST.in /
COPY pyproject.toml /
RUN mkdir /tests/
COPY tests /tests/
RUN python3 -m build --no-isolation --wheel
RUN pip3 install ./dist/gen_autoconf-*-py3-none-any.whl
RUN rm -rf /gen_autoconf*
RUN rm -f README.md
RUN rm -f LICENSE
RUN rm -f MANIFEST.in
RUN rm -f pyproject.toml
RUN rm -rf /build/
RUN rm -rf /dist/
RUN rm -rf /tests/

