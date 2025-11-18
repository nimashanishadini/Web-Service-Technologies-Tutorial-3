#!/bin/sh
# Licensed to the Apache Software Foundation (ASF)

MAVEN_HOME="$(dirname "$0")/.mvn/maven"
MAVEN_CMD="$MAVEN_HOME/bin/mvn"
MVNW_VERSION="${MVNW_VERSION:-3.9.4}"
MVNW_REPOURL="${MVNW_REPOURL:-https://repo.maven.apache.org/maven2}"

if [ ! -d "$MAVEN_HOME" ]; then
    echo "Downloading Maven $MVNW_VERSION..."
    mkdir -p "$(dirname "$0")/.mvn"
    curl -f -L -o "$(dirname "$0")/.mvn/apache-maven-$MVNW_VERSION-bin.zip" "$MVNW_REPOURL/org/apache/maven/apache-maven/$MVNW_VERSION/apache-maven-$MVNW_VERSION-bin.zip"
    
    echo "Extracting Maven..."
    unzip -q "$(dirname "$0")/.mvn/apache-maven-$MVNW_VERSION-bin.zip" -d "$(dirname "$0")/.mvn/"
    mv "$(dirname "$0")/.mvn/apache-maven-$MVNW_VERSION" "$MAVEN_HOME"
    rm "$(dirname "$0")/.mvn/apache-maven-$MVNW_VERSION-bin.zip"
fi

"$MAVEN_CMD" "$@"
