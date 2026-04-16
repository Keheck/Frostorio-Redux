#!/bin/bash

name=$(grep -P "(?<=name\": \")[[:alnum:]-]+" -o info.json)
version=$(grep -P "(?<=version\": \")[[:digit:]]+.[[:digit:]]+.[[:digit:]]+" -o info.json)

directory="$name"_"$version"
echo "Building" "$directory"

if [[ "$1" == "deploy" ]] then
    deploy_path=~/.factorio/mods/$directory
    echo "Deploying to" $deploy_path

    if [[ -d $deploy_path ]] then
        rm -rf $deploy_path
    fi

    echo $deploy_path
    mkdir -p $deploy_path
    cp -r $(find . -mindepth 1 -not -name "build.sh" -and -not -path "./.git*") "$deploy_path"

    echo "deployed"
fi