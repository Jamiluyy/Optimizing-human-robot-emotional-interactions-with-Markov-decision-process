function p = probcalcSAR2(xH, xT, xE, xM, xbH, xbT, xbE, xbM, xa, xo, xHn,xTn,xEn,xMn,xan)
pxan1 = (0.7*(xa==0) + 0.9*(xa==1))*(xo<2) + (0.2*(xa==0) + 0.3*(xa==1))*(xo==2);
pxan0 = 1 - pxan1;
pxan = pxan1*(xan==1) + pxan0*(xan==0);
% the alphas
a1xHnp = 0.4*(xa==0) + 0.7*(xa==1);
a2xHnp = 0.2;a3xHnp = 0;a4xHnp = 0;
a1xHns = 0.6*(xa==0) + 0.3*(xa==1);
a2xHns = 0.8;a3xHns = 0.7;a4xHns = 0.3;
a1xHnm = 0;a2xHnm = 0;
a3xHnm = 0.3;a4xHnm = 0.7;
%probability of new Happy emotion positive, same and minus
pxHnp = a1xHnp*(xbH==1)*(xH==0) + a2xHnp*(xbH==0)*(xH==0) + a3xHnp*(xbH==1)*(xH==1) + a4xHnp*(xbH==0)*(xH==1);
pxHns = a1xHns*(xbH==1)*(xH==0) + a2xHns*(xbH==0)*(xH==0) + a3xHns*(xbH==1)*(xH==1) + a4xHns*(xbH==0)*(xH==1);
pxHnm = a1xHnm*(xbH==1)*(xH==0) + a2xHnm*(xbH==0)*(xH==0) + a3xHnm*(xbH==1)*(xH==1) + a4xHnm*(xbH==0)*(xH==1);
pxHn = pxHnm*(xHn<xH) + pxHns*(xHn==xH) + pxHnp*(xHn>xH);
%probability of new Trust emotion positive, same and minus
pxTnp = a1xHnp*(xbT==1)*(xT==0) + a2xHnp*(xbT==0)*(xT==0) + a3xHnp*(xbT==1)*(xT==1) + a4xHnp*(xbT==0)*(xT==1);
pxTns = a1xHns*(xbT==1)*(xT==0) + a2xHns*(xbT==0)*(xT==0) + a3xHns*(xbT==1)*(xT==1) + a4xHns*(xbT==0)*(xT==1);
pxTnm = a1xHnm*(xbT==1)*(xT==0) + a2xHnm*(xbT==0)*(xT==0) + a3xHnm*(xbT==1)*(xT==1) + a4xHnm*(xbT==0)*(xT==1);
pxTn = pxTnm*(xTn<xT) + pxTns*(xTn==xT) + pxTnp*(xTn>xT);
%probability of new Excitement emotion positive, same and minus
pxEnp = a1xHnp*(xbE==1)*(xE==0) + a2xHnp*(xbE==0)*(xE==0) + a3xHnp*(xbE==1)*(xE==1) + a4xHnp*(xbE==0)*(xE==1);
pxEns = a1xHns*(xbE==1)*(xE==0) + a2xHns*(xbE==0)*(xE==0) + a3xHns*(xbE==1)*(xE==1) + a4xHns*(xbE==0)*(xE==1);
pxEnm = a1xHnm*(xbE==1)*(xE==0) + a2xHnm*(xbE==0)*(xE==0) + a3xHnm*(xbE==1)*(xE==1) + a4xHnm*(xbE==0)*(xE==1);
pxEn = pxEnm*(xEn<xE) + pxEns*(xEn==xE) + pxEnp*(xEn>xE);
%probability of new Motivation emotion positive, same and minus
pxMnp = a1xHnp*(xbM==1)*(xM==0) + a2xHnp*(xbM==0)*(xM==0) + a3xHnp*(xbM==1)*(xM==1) + a4xHnp*(xbM==0)*(xM==1);
pxMns = a1xHns*(xbM==1)*(xM==0) + a2xHns*(xbM==0)*(xM==0) + a3xHns*(xbM==1)*(xM==1) + a4xHns*(xbM==0)*(xM==1);
pxMnm = a1xHnm*(xbM==1)*(xM==0) + a2xHnm*(xbM==0)*(xM==0) + a3xHnm*(xbM==1)*(xM==1) + a4xHnm*(xbM==0)*(xM==1);
pxMn = pxMnm*(xMn<xM) + pxMns*(xMn==xM) + pxMnp*(xMn>xM);

p = pxan*pxHn*pxTn*pxEn*pxMn;