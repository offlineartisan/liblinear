import os, statistics, subprocess
for n in [64,256,1024,4096,16384,65536]:
 d=[[],[]];s=set()
 for j in range(10):
  for k in [j%2,1-j%2]:
   a,b=subprocess.check_output(['taskset','-c',os.environ.get('CPU','8'),['./pcg-base','./pcg-opt'][k],str(n)]).split()
   d[k].append(float(a));s.add(b)
 assert len(s)==1
 print(n,list(map(statistics.median,d)),statistics.median(d[0])/statistics.median(d[1]),flush=True)
