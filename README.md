# Mini nextflow pipeline to accelerate the obtention of co-assemblies


The idea of ​​this pipeline is to isolate the computationally demanding co-assembly component. From co-assembly groups and prepared reads, the pipeline produces co-assemblies for each group, which can be as inputs into the metagenomics_nf pipeline.

**Pay attention to used prepared reads, which means that reads were already trimmed and subjected to the decontamination step**

