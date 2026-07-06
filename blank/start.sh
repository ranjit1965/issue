#!/bin/bash


useradd student

echo "exit" >> /home/student/.bashrc

chown student:student /home/student/.bashrc

echo "Issue Created"
