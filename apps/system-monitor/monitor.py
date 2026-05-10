#!/usr/bin/env python3
import psutil,time
while True:
    print({'cpu':psutil.cpu_percent(),'mem':psutil.virtual_memory().percent})
    time.sleep(2)
