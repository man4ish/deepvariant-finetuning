#!/bin/bash

docker run -v $PWD:/input -t google/deepvariant:1.5.0 \
/opt/deepvariant/bin/run_deepvariant \
--model_type=WGS \
--customized_model=/input/models/custom_model \
--ref=/input/data/GRCh38.chr20.small.fa \
--reads=/input/data/CEU_trio.small.bam \
--output_vcf=/input/data/output_finetuned.vcf \
--num_shards=4

