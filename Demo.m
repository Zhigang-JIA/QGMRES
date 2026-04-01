%% Section 5: Example 1: Three-dimensional Signal
% in paper:
% Zhigang Jia and Michael K. Ng, "Structure preserving quaternion
% generalized minimal residual method."

%  Contact information
% _________________________
% 
%   If there is any suggestion or comment, please feel free to contact the following authors:
%   
% 	Zhigang Jia:  School of Mathematics and Statistics, Jiangsu Normal University,
%                          Xuzhou, China (zhgjia@jsnu.edu.cn) 

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
clc
clear
close all
%% %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%% test signal matrix
% signal Lorenz Attractor
sigma = 10;
beta = 8/3;
rho = 28;
% coupled differential equations
f = @(t,a) [-sigma*a(1) + sigma*a(2); rho*a(1) - a(2) - a(1)*a(3); -beta*a(3) + a(1)*a(2)];
T=10
[t,a] = ode45(f,[0 T],[1 1 1]);% [0 1],[0 2],[0 3] are good for QGMRES; 10
N=length(t);
signal=[zeros(N,1),a(:,1),a(:,2),a(:,3)];  %

%% generate X
rand('seed',0); %#ok<RAND>
delta=1; % in example
s=signal+rand(size(signal))*delta;
obs=s;
s(:,1)=zeros(N,1);
% by quaternion filter operator
%disp('-----------------------filtered signal-----------------------');
[N,dim]=size(s)  ;
t=1;
%square case:
ny=N-1; mx=N-1;
% least square
w=(ones((ny+1),4)*diag([1,1,1,1]));
w=w/sum(sum(w));
% by matrix
s=[s(end-ny+1:end,:);s;s(1:mx,:)];
S=[];
for i=1:mx+1
    for j=1:ny+1
        id=ny+t+i-j;
        S(i,j)=s(id,1);
        S(i,(ny+1)+j)=s(id,2);
        S(i,2*(ny+1)+j)=s(id,3);
        S(i,3*(ny+1)+j)=s(id,4);
    end
end
fs=signal;
% to solve linear system
if mx==ny %linear system
    A=S;
    b=signal(:);
    b(1:size(A,1))=zeros(size(A,1),1);
    x=w;
 else  % least square problem --->normal equation
    A=timesQ(transQ(S),S);
    b=timesQ(transQ(S),signal);
    b=b(:);
    b=b+rand(size(b));% noised
    b(1:size(A,1))=zeros(size(A,1),1);
    x=w;
end
%
N=size(A,2)/4
tol=1.0e-6;
b=signal;
m=N;
x0=zeros(N,4);
r0=b-timesQ(A,x0);
beta=normQ(r0);
v1=r0/beta;
A0=A(:,1:N); A2=A(:,N+1:2*N);A1=A(:,2*N+1:3*N);A3=A(:,3*N+1:4*N);
b_0=b(:,1);b_2=b(:,2);b_1=b(:,3);b_3=b(:,4);

%% test GMRESQsparse
disp('start GMRESQ')
tic
[xm_0,xm_1,xm_2,xm_3,res,V0,V1,V2,V3,iter,resv]= GMRESQsparse(A0,A1,A2,A3,b_0,b_1,b_2,b_3,tol);

toc_gmresQ=toc
iter_gmresQ=iter
res_gmresQ=res
resv_gmresQ=resv;

%% signal
% observed signal 
% signal 
createfigure3([obs(:,2),obs(:,3),obs(:,4)])
createfigure4(obs(:,2),obs(:,3),obs(:,4))

%gmresQ
[dy0,dy1,dy2,dy3]=timesQsparse(A0,A1,A2,A3,xm_0,xm_1,xm_2,xm_3);
createfigure3([dy2,dy1,dy3])
createfigure4(dy2,dy1,dy3)

% right hand
createfigure3([b_2,b_1,b_3])
createfigure4(b_2,b_1,b_3)
%% plot residual vector
figure;plot(resv_gmresQ(:,3));
