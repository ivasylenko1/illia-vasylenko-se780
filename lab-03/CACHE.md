# Cache
First run without cahcing took 127 s
https://github.com/ivasylenko1/illia-vasylenko-se780/actions/runs/50506720974

second run took just 39s, when caching was added
https://github.com/ivasylenko1/illia-vasylenko-se780/actions/runs/50509174074

Saved 88s, 69% faster:
Most gains camebecause of Docker layer cache (build job from 104s to 15s), every step was actully cached.
Unfortunately pip cache did not really help, because its key was new, so nothing was found.