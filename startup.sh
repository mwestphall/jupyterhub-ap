#!/bin/bash
env | grep JUPYTER >> /etc/environment
env | grep JPY     >> /etc/environment

/start.sh
