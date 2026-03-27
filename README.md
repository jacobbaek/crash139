# introduce 
This pod will be crashed with 139 exit code after 60s.
Yaml files help to get coredump file.

# things to know

> core_pattern shouldn't has '|' symbol.
> /var/lib/aks-core(core_pattern) has to be writable.
> ulimit -c != 0

# How to run
```
docker build -t <your-registry>/crash139:debug .
docker push <your-registry>/crash139:debug

kubectl apply -f corepattern-ds.yaml    # change core_pattern into /var/lib/aks-core
kubectl apply -f coredump-pod.yaml      # sample pod with sidecar
```
