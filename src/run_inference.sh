#!/bin/bash

docker run --platform linux/amd64 -v $PWD:/input -t google/deepvariant:1.5.0 \
/opt/deepvariant/bin/run_deepvariant \
--model_type=WGS \
--ref=/input/data/GRCh38.chr20.small.fa \
--reads=/input/data/CEU_trio.small.bam \
--output_vcf=/input/data/output.vcf \
--num_shards=4

