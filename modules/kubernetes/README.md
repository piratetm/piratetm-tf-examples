# Module `kubernetes`

A managed Kubernetes cluster whose worker pools are described by size (`min_cpu`, `min_ram_mb`): the cheapest tariff
that fits is picked for each pool.

A pool's tariff, labels and taints are fixed once made — to change them add a pool under a new name and remove the old
one in a second apply. Sizes and the control plane size change in place.
