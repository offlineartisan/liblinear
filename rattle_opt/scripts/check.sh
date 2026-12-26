#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."
scripts/prove.sh
work=$(mktemp -d "${SCRATCH:-$HOME/scratch}/pcg-XXXXXX")
trap 'rm -rf "$work"' EXIT
cp scripts/pcg.{cpp,py} "$work"
for arm in base opt; do
  ref=HEAD
  if [[ $arm == opt ]]; then ref=${TOPIC:-perf/pcg-direction}; fi
  mkdir "$work/$arm"
  git -C .. archive "$ref" newton.cpp newton.h linear.cpp linear.h Makefile train.c predict.c blas heart_scale | tar -x -C "$work/$arm"
  (cd "$work/$arm"; make -j2
   g++ -O3 -fPIC -I. ../pcg.cpp newton.cpp blas/blas.a -o "../pcg-$arm"
   g++ -O3 -fPIC -fstack-usage -c newton.cpp -o audit.o
   grep 'NEWTON::pcg(' audit.su
   size -A train | grep '^.text'
   g++ -O1 -g -fsanitize=address,undefined -I. ../pcg.cpp newton.cpp blas/blas.a -o san
   ./san 1024
   for solver in 0 2 11; do
     ./train -q -s "$solver" heart_scale "$solver.model"
     ./predict heart_scale "$solver.model" "$solver.pred"
   done)
done
cd "$work"
for file in base/*.model base/*.pred; do cmp "$file" "opt/${file#base/}"; done
python3 pcg.py
