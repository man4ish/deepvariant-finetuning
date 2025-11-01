#!/bin/bash

docker run -v $PWD:/input -t google/deepvariant:1.5.0 \
/opt/deepvariant/bin/make_examples \
--mode training \
--ref=/input/data/GRCh38.chr20.small.fa \
--reads=/input/data/CEU_trio.small.bam \
--examples=/input/data/examples.tfrecord.gz

