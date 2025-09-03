#!/bin/bash

source $HOME/miniconda3/etc/profile.d/conda.sh

export NXF_OPTS="-Xms500M -Xmx2G"
export NXF_OFFLINE=true

conda activate nextflow

sbatch -D $PWD \
  --account=${SLURM_ACCT} \
  --partition=${PARTITION} \
  --clusters=gpsc8 \
  --job-name=coassemblies_nf \
  --output=results/logs/stdout.out \
  --error=results/logs/stderr.err \
  --time=144:00:00 \
  --ntasks=1 \
  --nodes=1 \
  --cpus-per-task=2 \
  --export=ALL \
  --wrap="nextflow -log ./results/logs/nextflow.log run ./main.nf -profile gpsc ./nextflow.config -resume"