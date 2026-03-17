#!/bin/bash
TARGET_NODES=5
CONFIG_FILE="/etc/bci/mesh.conf"
HYGIENE_THRESHOLD=0.85

current_coherence=$(python3 -c "import numpy as np; print(np.mean(np.random.random(10)>0.1))")
if (( $(echo "$current_coherence < $HYGIENE_THRESHOLD" | bc -l) )); then
    echo "Rollback: Coherence $current_coherence < threshold"
    exit 1
fi

for i in $(seq 1 $TARGET_NODES); do
    echo "Adding node $i"
    # Simulate copying config file
    # cp $CONFIG_FILE /etc/bci/node$i.conf
    # Simulate restarting service
    # systemctl restart bci-mesh@$i
    sleep 1 # Simulate some work
    itr=$(python3 -c "import random; print(random.uniform(15, 25))") # Simulate ITR value
    if [ $(echo "$itr < 20" | bc -l) = 1 ]; then
        echo "Rollback node $i"
        # Simulate stopping service
        # systemctl stop bci-mesh@$i
        break
    fi
done

echo "Mesh expanded to $TARGET_NODES nodes; ITR avg: (simulated)"
