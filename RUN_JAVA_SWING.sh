#!/usr/bin/env bash
set -euo pipefail
ROOT="$(cd "$(dirname "$0")" && pwd)"
DIR="$ROOT/java/swing-desktop"
JAR="$DIR/target/sport-court-swing-1.0.0.jar"
MAIN="vn.sport.desktop.app.SportCourtSwingApp"
cd "$ROOT"

if [[ ! -f "$JAR" ]]; then
  mvn -o -B -f "$DIR/pom.xml" package || mvn -B -f "$DIR/pom.xml" package
fi

if [[ -z "${GDK_SCALE:-}" ]]; then
  export GDK_SCALE=2
fi

if [[ -f "$JAR" ]]; then
  exec java -jar "$JAR"
else
  CP="$DIR/target/classes:$(find "$HOME/.m2/repository" -name '*.jar' | tr '\n' ':')"
  exec java -cp "$CP" "$MAIN"
fi