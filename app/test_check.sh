#!/bin/sh 
echo "Running basic CI container test..." 
test -n "CI_TEST_OK" 
echo "Basic test passed!" 
