#!/bin/bash
mvn clean install
mvn "-Dexec.args=-classpath %classpath org.bitvision.arcomagemsxcardeditormaven.ArcoMageMSXCardEditorMainJFrame" -Dexec.executable=/usr/lib/jvm/java-1.7.0-openjdk-amd64/bin/java org.codehaus.mojo:exec-maven-plugin:1.2.1:exec

