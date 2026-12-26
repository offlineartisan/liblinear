#include <cstdio>
#include <cmath>
#include <cstdlib>
#include <chrono>
#include <vector>
#include "newton.h"
struct Diagonal : function {
 int n;
 std::vector<double> h;
 Diagonal(int n):n(n),h(n){for(int i=0;i<n;i++)h[i]=1+i%31;}
 double fun(double*w){double sum=0;for(int i=0;i<n;i++)sum+=w[i]*(.5*h[i]*w[i]-1);return sum;}
 void grad(double*w,double*g){for(int i=0;i<n;i++)g[i]=h[i]*w[i]-1;}
 void Hv(double*s,double*out){for(int i=0;i<n;i++)out[i]=h[i]*s[i];}
 int get_nr_variable(){return n;}
 void get_diag_preconditioner(double*M){for(int i=0;i<n;i++)M[i]=1;}
};
int main(int argc,char**argv){
 int n=atoi(argv[1]);Diagonal f(n);NEWTON sol(&f,1e-6,.001);
 sol.set_print_string([](const char*){});std::vector<double>w(n);
 auto t=std::chrono::steady_clock::now();
 for(int i=0;i<1+1000000/n;i++){std::fill(w.begin(),w.end(),0);sol.newton(w.data());}
 printf("%.4f %a\n",std::chrono::duration<double,std::milli>(std::chrono::steady_clock::now()-t).count(),f.fun(w.data()));
}
