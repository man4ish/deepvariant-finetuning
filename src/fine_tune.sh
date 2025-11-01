#!/bin/bash

docker run -v $PWD:/input -t google/deepvariant:1.5.0 \
/opt/deepvariant/bin/model_train \
--examples=/input/data/examples.tfrecord.gz \
--output_dir=/input/models/custom_model \
--pretrained_model=/opt/deepvariant/model/WGS

