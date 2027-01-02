-- 640 600
local A=ars; local f=string.format; local cos,sin,pi=math.cos,math.sin,math.pi; A.cx,A.cy=320,372
A.stelle(40,640,300)
-- Meru, far off, with its own light, and the lower peaks left behind
for i=0,20 do local a=pi+pi*i/20; A.raw(f('\\path[draw=accento,line width=1.1,line cap=round,opacity=0.6] (%.1f,%.1f) -- (%.1f,%.1f);',196+70*cos(a),150+70*sin(a),196+(i%2==0 and 122 or 98)*cos(a),150+(i%2==0 and 122 or 98)*sin(a))) end
A.monte(-250,-106,-130,92,262,{m='e',t=1,seme=3,n=12,d=-9500}); do local a,b,c,g={A.P(-245,-102,132)},{A.P(-322,-44,-122)},{A.P(-170,-170,-122)},{A.P(-200,-60,-122)}; A.item(-9501,'\\path[fill=e3] '..A.tikzpath({a,b,g,c},true)..';') end; A.monte(-190,78,-108,50,104,{neve=true,seme=8,n=8,d=-9300}); A.monte(126,-126,-138,52,120,{neve=true,seme=6,n=8,d=-9200})
local function nube(d,X,Y,s) local r=A.raw; A.raw=function(t) A.item(d,t) end; A.nuvola(X,Y,s); A.raw=r end
nube(-9450,112,352,1.3); nube(-9450,300,346,1.3); nube(-9250,92,446,1.7); nube(-9150,538,530,1.75); nube(-9150,470,548,1.1)
-- the last height: a crag whose top is snow
local cx,cy0=-8,64; do local n=18; local K={{104,0},{121,-24},{118,-62},{64,-116},{1,-152}}; local function q(i,k) local a=(i+(k%2)*0.5)*2*pi/n; local r=K[k][1]*(1+0.07*sin(i%n*2.3+k)+0.04*sin(i%n*5.1+k*2)); return {cx+r*cos(a),cy0+r*sin(a),K[k][2]+(k>1 and 9*sin(i%n*1.7+k) or 0)} end
  local fc={}; local function face(a,b,c,neve) local u={b[1]-a[1],b[2]-a[2],b[3]-a[3]}; local v={c[1]-a[1],c[2]-a[2],c[3]-a[3]}; local nn=A.norm{u[2]*v[3]-u[3]*v[2],u[3]*v[1]-u[1]*v[3],u[1]*v[2]-u[2]*v[1]}; local m={(a[1]+b[1]+c[1])/3-cx,(a[2]+b[2]+c[2])/3-cy0}; if nn[1]*m[1]+nn[2]*m[2]<0 then nn={-nn[1],-nn[2],-nn[3]} end if nn[1]+nn[2]+nn[3]>0.02 then fc[#fc+1]={(a[3]+b[3]+c[3])/3+0.01*(m[1]+m[2]),A.pezzo({a,b,c},A.shade(neve and 'c' or 'p',{nn[1],nn[2],math.max(nn[3],-0.1)},neve and 2 or 0),'linea',(a[3]+b[3]+c[3])/3<-90 and 0.35 or 0.6)} end end
  for k=4,1,-1 do for i=0,n-1 do local a,b=q(i,k),q(i+1,k); if k%2==1 then local c,d,e=q(i-1+1,k+1),q(i+1,k+1),q(i+2,k+1); face(a,b,d,k==1 and i%3~=1); face(a,c,d,k==1 and i%4==0) else local c,d=q(i-1,k+1),q(i,k+1); face(a,b,d); face(a,c,d) end end end
  table.sort(fc,function(a,b) return a[1]<b[1] end); local s={} for _,x in ipairs(fc) do s[#s+1]=x[2] end A.item(-9000,table.concat(s))
  local t={} for i=0,n-1 do t[#t+1]=q(i,1) end t[#t+1]=t[1]; t=A.liscia(t,4); A.item(-8900,'\\path[fill=c5,draw=chiaro,line width=1.4] '..A.tikzpath(t,true)..';')
  for i,w in ipairs{{-60,30,46},{20,10,52},{-50,120,40},{40,110,44}} do local X,Y=A.P(w[1],w[2],0); A.item(-8890,f('\\path[fill=chiaro,opacity=0.75] (%.1f,%.1f) .. controls (%.1f,%.1f) and (%.1f,%.1f) .. (%.1f,%.1f) .. controls (%.1f,%.1f) .. cycle;',X-w[3],Y,X-w[3]*0.3,Y-9,X+w[3]*0.4,Y-7,X+w[3],Y+1,X,Y+1)) end end
-- the track of one man and one dog
for i=0,7 do local u=i/7; local x,y=-44+36*u,150-66*u; local X,Y=A.P(x+(i%2==0 and -5 or 5),y,0.3); A.item(-8880,f('\\path[fill=c3] (%.1f,%.1f) ellipse (4.4 and 2.4);',X,Y)); local U,V=A.P(x+30+(i%2==0 and -3 or 3),y+4,0.3); A.item(-8880,f('\\path[fill=c3] (%.1f,%.1f) ellipse (2.1 and 1.3);',U,V)) end
-- the king without a kingdom, and the dog
A.persona{x=-12,y=72,s=2.3,dir=-50,veste='p',t=0.9,capo='crocchia',chioma='e',fascia='e',dx={9,1,38},sx={9,-1,38}}
A.cane{x=44,y=88,s=1.75,dir=-50,m='e',t=0.4}
-- Indra comes down with the chariot
local zx,zy,zz=132,-76,112; for k=1,5 do local X,Y=A.P(zx,zy,zz+56); A.raw(f('\\path[draw=ciano,line width=%.1f,opacity=%.2f] (%.1f,%.1f) circle (%d);',2-0.25*k,0.75-0.12*k,X,Y,64+18*k)) end
A.nube(zx-4,zy+6,zz-4,1.45,{d=230,m='c',t=0.6}); A.nube(zx,zy+92,zz-30,1.0,{d=232,m='c',t=0.4})
A.carro(zx,zy,zz+6,2.0,'+y',{}); for _,q in ipairs{{zx-20,zy+92,300},{zx+20,zy+86,330}} do A.cavallo{x=q[1],y=q[2],z=zz-18,s=1.55,dir='+y',m='e',t=0.9,criniera='p',corsa=true,d=q[3]} end
A.persona{x=zx,y=zy-4,z=zz+36,s=2.1,dir='+y',veste='c',t=1,capo='corona',fascia='e',dx={14,6,40},sx={13,-5,34},d=262}
A.flush()
A.fine()
