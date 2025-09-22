#!/usr/bin/env bash
set -euo pipefail

apt-get update
apt-get install -y --no-install-recommends \
  python3.7 python3.7-distutils python3-pip build-essential cmake \
  libxerces-c-dev libfox-1.6-dev libgdal-dev libproj-dev \
  libglu1-mesa libsm6 libxext6 libxrender1 curl unzip ca-certificates
python3.7 -m pip install --upgrade pip==21.3.1 setuptools==59.8.0 wheel

cd /opt
curl -L -o sumo.zip \
  https://downloads.sourceforge.net/project/sumo/sumo/version_1_15_0/sumo-src-1.15.0.zip
unzip -q sumo.zip && rm sumo.zip
cd sumo-1.15.0 && mkdir build && cd build
cmake .. -DCMAKE_INSTALL_PREFIX=/usr
make -j"$(nproc)" && make install
echo 'export SUMO_HOME=/usr/share/sumo' >> /etc/profile.d/sumo.sh

cd /workspaces/TrafficLightControl_QS
python3.7 -m pip install -r requirements.txt