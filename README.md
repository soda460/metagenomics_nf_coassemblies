# Mini nextflow pipeline to accelerate the obtention of co-assemblies


The idea of ​​this pipeline is to isolate the computationally demanding co-assembly component. From co-assembly groups and prepared reads, the pipeline produces co-assemblies for each group, which can be used as inputs into the [metagenomics_nf pipeline](https://github.com/AAFC-Bioinfo-AAC/metagenomics-nf).

**Pay attention to used prepared reads, which means that reads were already trimmed and subjected to the decontamination step**

## Run it on AAFC biocluster :

```shell
qsub biocluster_qsub.sh
```


## Run it on the GPSC :

```shell
bash gpsc_run.sh
```