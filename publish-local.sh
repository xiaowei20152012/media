#!/bin/bash
# Publish media3 libraries to local Maven repository

echo "Publishing media3 libraries to local Maven..."

./gradlew \
  :lib-common:publishToMavenLocal \
  :lib-exoplayer:publishToMavenLocal \
  :lib-datasource:publishToMavenLocal \
  :lib-extractor:publishToMavenLocal \
  :lib-decoder:publishToMavenLocal \
  :lib-container:publishToMavenLocal \
  :lib-database:publishToMavenLocal \
  :lib-ui:publishToMavenLocal \
  --console=plain

echo "Done! Libraries published to ~/.m2/repository"
