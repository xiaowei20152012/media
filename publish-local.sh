#!/bin/bash
# Publish media3 libraries to local Maven repository (~/.m2/repository)
#
# 消费方是 media3ext 与 ViAndroid，两者的 settings 里 mavenLocal() 排在
# google() 之前，所以这里发布的版本会**遮蔽** Google 官方的同版本号产物。
# 换句话说：发布之后 ViAndroid 拿到的 media3 就是这棵源码树的构建，
# 包含本地补丁（AviExtractor 的 DIV3/div3 FourCC 映射）。
#
# 关于 1.11.x 的结构变化（相对 1.7.1）：
#   - 旧的根 build.gradle 里那个 `ext { mavenRepo }` 补丁已**不再需要** ——
#     上游在 build-logic/src/main/kotlin/media3.publish.gradle.kts 里
#     自己采用了同样的 findProperty("mavenRepo") 机制。
#   - publishToMavenLocal 是 maven-publish 插件的标准任务，不依赖那个属性，
#     所以这里不传 -PmavenRepo。
#
# 模块清单与 1.7.1 时相同 —— 这 8 个 gradle 名在 1.11.1 的
# build-logic-settings/.../Media3Modules.kt 里全部仍然存在（已核对）。

set -eo pipefail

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
