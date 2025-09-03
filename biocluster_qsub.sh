#!/bin/bash

#$ -N nf_coassemblies
#$ -o nf_coassemblies.out
#$ -e nf_coassemblies.err
#$ -V
#$ -cwd
#$ -b n
#$ -V
#$ -S /bin/bash
#$ -pe smp 2

eval "$(conda shell.bash hook)"
conda activate nextflow
nextflow run main.nf -profile biocluster -resume
conda deactivate
