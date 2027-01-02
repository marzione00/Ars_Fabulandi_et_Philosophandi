-- 640 566
local A=ars; local cos,sin,pi=math.cos,math.sin,math.pi; A.cx,A.cy=320,330
local function terra(X,Y,z) local a,b=(X-A.cx)/0.8660254,2*(Y+(z or 0)-A.cy); return (a+b)/2,(b-a)/2 end
A.stelle(40,640,330)
for k=3,1,-1 do A.raw(string.format('\\path[fill=e4,opacity=%.2f] (462,150) ellipse (%.1f and %.1f);',0.05+0.02*(4-k),70+34*k,60+34*k)) end
-- the house she leaves, without light
local hx,hy=terra(106,356); A.isola(74,74,{x=hx,y=hy,fondo=62,seme=3,n=24}); A.capanna(hx-14,hy-14,0,1.75,{porta=45})
-- the gods' island, with its tree of ripe fruit
local gx,gy=terra(468,212); A.isola(114,106,{x=gx,y=gy,fondo=62,seme=12,n=22})
local tx,ty=gx+34,gy-76; A.albero(tx,ty,0,1.9,{storto=3}); local X,Y=A.P(tx,ty,0); for i,q in ipairs{{-36,-92},{-12,-78},{20,-88},{40,-100},{4,-112},{-20,-112},{22,-126}} do A.item(300+i*0.01,string.format('\\path[fill=e4,draw=e1,line width=0.9] (%.1f,%.1f) circle (5.2); \\path[fill=chiaro,opacity=0.6] (%.1f,%.1f) circle (1.5);',X+q[1],Y+q[2],X+q[1]-1.5,Y+q[2]-1.8)) end
-- Indra receives her; the drums sound by themselves
A.persona{x=gx+6,y=gy+2,s=1.95,dir=75,veste='c',t=0.2,capo='corona',dx={12,12,40},sx={12,-10,42},fascia='e'}
for _,q in ipairs{{gx-52,gy+36,58,1.5},{gx-64,gy-6,84,1.25}} do local s=q[4]; A.tornio(q[1],q[2],q[3],{{8*s,0},{11.5*s,7*s},{11.5*s,11*s},{8*s,18*s}},'e',{t=1,orli={1,2,3,4}}); A.item(q[1]+q[2]+q[3]+1,'\\path[fill=p5,draw=linea,line width=0.6] '..A.tikzpath(A.ring(q[1],q[2],q[3]+18*s,8*s,0,360,24),true)..';'); local X,Y=A.P(q[1],q[2],q[3]+18*s); for k=1,3 do A.item(0,string.format('\\path[draw=accento,line width=1.1,line cap=round,opacity=%.2f] (%.1f,%.1f) arc[start angle=200,end angle=340,x radius=%.1f,y radius=%.1f];',1.05-0.25*k,X-(6+6*k)*s*0.94,Y-5-5*k,(6+6*k)*s,(5+4*k)*s)) end end
-- the road of light between the two
local function via(u) local a,b,c,d={124,384},{140,572},{430,590},{462,268}; local v=1-u; local function q(i) return v^3*a[i]+3*v*v*u*b[i]+3*v*u*u*c[i]+u^3*d[i] end return q(1),q(2) end
for k,w in ipairs{1,0.62} do local L,R={}, {} for i=0,36 do local u=i/36; local X,Y=via(u); local X2,Y2=via(u+0.01); local nx,ny=-(Y2-Y),(X2-X); local n=math.sqrt(nx*nx+ny*ny); local h=w*(9+26*sin(pi*math.min(1,u*0.92+0.05))); L[#L+1]={X+nx/n*h,Y+ny/n*h*0.55}; R[#R+1]={X-nx/n*h,Y-ny/n*h*0.55} end local p={} for _,q in ipairs(L) do p[#p+1]=q end for i=#R,1,-1 do p[#p+1]=R[i] end A.item(150+k,'\\path[fill='..(k==1 and 'c3' or 'c4')..',opacity='..(k==1 and 0.75 or 0.55)..(k==1 and ',draw=c5,line width=1' or '')..'] '..A.tikzpath(p,true)..';') end
-- a light figure for crowds, on the page: the silhouette of A.persona in few strokes; v=1 looks to the right, v=-1 to the left
local function figurina(X,Y,s,m,t,v,capo,d,o) o=o or {}; local K=1.2247*s; local pr={{11.6,0},{9.8,13},{7.6,26},{8.1,31},{9.3,37},{9,41.5},{5.8,44.6},{2.5,46.4},{2.4,49}}; local g={}
  local function tono(i) return m..math.max(1,math.min(5,i+t)) end
  local function fascia(a,b,c) local p={} for _,q in ipairs(pr) do p[#p+1]={X+q[1]*a*K,Y-q[2]*s+7.9*s*math.sqrt(1-a*a)*(q[1]/11.6)} end for i=#pr,1,-1 do local q=pr[i]; p[#p+1]={X+q[1]*b*K,Y-q[2]*s+7.9*s*math.sqrt(1-b*b)*(q[1]/11.6)} end table.insert(p,1,{X+11.6*(a+b)/2*K,Y+7.9*s*math.sqrt(1-((a+b)/2)^2)}); g[#g+1]='\\path[fill='..c..',draw='..c..',line width=0.3] '..A.tikzpath(p,true)..';' end
  local op={} for i=1,#pr do op[#op+1]={X+pr[i][1]*K,Y-pr[i][2]*s+0.01} end for i=#pr,1,-1 do op[#op+1]={X-pr[i][1]*K,Y-pr[i][2]*s} end for i=1,7 do local a=pi+pi*i/8; op[#op+1]={X+11.6*K*cos(a),Y-7.9*s*sin(a)} end
  local hx,hy,r=X+v*1.1*s,Y-54.5*s,5.9*K*0.97
  if capo=='velo' then g[#g+1]=string.format('\\path[fill=%s,draw=linea,line width=0.7] (%.1f,%.1f) .. controls (%.1f,%.1f) and (%.1f,%.1f) .. (%.1f,%.1f) .. controls (%.1f,%.1f) and (%.1f,%.1f) .. (%.1f,%.1f) -- cycle;',o.velo or 'p3',hx-v*1.3*r,hy+3.1*r,hx-v*1.5*r,hy-2*r,hx+v*0.9*r,hy-2*r,hx+v*0.95*r,hy-0.2*r,hx+v*0.6*r,hy+1.4*r,hx+v*0.5*r,hy+2*r,hx+v*0.2*r,hy+3.1*r) end
  fascia(-1,-0.5,tono(2)); fascia(-0.5,0.1,tono(3)); fascia(0.1,0.72,tono(4)); fascia(0.72,1,tono(3)); g[#g+1]='\\path[draw='..(o.line or 'linea')..',line width=0.8,line join=round] '..A.tikzpath(op,true)..';'
  if capo=='velo' then g[#g+1]=string.format('\\path[fill=%s,draw=linea,line width=0.7] (%.1f,%.1f) .. controls (%.1f,%.1f) and (%.1f,%.1f) .. (%.1f,%.1f) -- (%.1f,%.1f) .. controls (%.1f,%.1f) .. (%.1f,%.1f) -- cycle;',o.velo or 'p3',hx-v*1.35*r,hy+2.9*r,hx-v*1.7*r,hy-2*r,hx+v*0.6*r,hy-1.9*r,hx+v*0.75*r,hy-0.75*r,hx-v*0.1*r,hy-0.5*r,hx-v*0.5*r,hy+0.8*r,hx-v*0.1*r,hy+2.7*r); g[#g+1]=string.format('\\path[fill=p4,draw=linea,line width=0.6] (%.1f,%.1f) circle (%.1f);',hx+v*0.28*r,hy+0.1*r,r*0.74)
  else g[#g+1]=string.format('\\path[fill=p4,draw=linea,line width=0.7] (%.1f,%.1f) circle (%.1f); \\path[fill=%s,draw=linea,line width=0.6] (%.1f,%.1f) .. controls (%.1f,%.1f) and (%.1f,%.1f) .. (%.1f,%.1f) -- cycle; \\path[draw=e5,line width=%.1f] (%.1f,%.1f) -- (%.1f,%.1f); \\path[fill=c5] (%.1f,%.1f) circle (%.1f);',hx,hy,r,o.chioma or 'e1',hx-v*0.75*r,hy+0.8*r,hx-v*1.9*r,hy-0.7*r,hx-v*0.2*r,hy-2*r,hx+v*0.75*r,hy-0.72*r,2.2*s,hx-v*0.72*r,hy-0.95*r,hx+v*0.72*r,hy-0.80*r,hx+v*0.85*r,hy-0.9*r,1.5*s) end
  local a=string.format('(%.1f,%.1f) .. controls (%.1f,%.1f) .. (%.1f,%.1f)',X+v*2*s,Y-37*s,X+v*5*s,Y-25*s,X+v*17*s,Y-31*s); g[#g+1]=string.format('\\path[draw=linea,line width=%.1f,line cap=round] %s; \\path[draw=p4,line width=%.1f,line cap=round] %s;',4.9*s,a,3.9*s,a)
  A.item(d,table.concat(g)) end
-- the seven sisters, and Śrī before them
local col={'e','p','c','e','p','c','e'}
for i=1,7 do local X,Y=via(0.045+0.09*i); figurina(X,Y+2,1.16+0.065*i,col[i],(col[i]=='p') and 1 or 0,1,(i%2==0) and 'velo' or 'tiara',200+Y,{velo=(col[i]=='c') and 'e4' or 'c4'}) end
local X,Y=via(0.845); local x,y=terra(X,Y+2); A.loto(x,y,2,1.9); for k=0,2 do A.item(690-k,string.format('\\path[draw=accento,line width=%.1f,opacity=%.2f] (%.1f,%.1f) circle (%.1f);',1.3-0.3*k,0.95-0.25*k,X,Y-74,60+12*k)) end A.item(687,string.format('\\path[fill=chiaro,opacity=0.13] (%.1f,%.1f) circle (60);',X,Y-74))
A.persona{x=x,y=y,z=6,s=2.35,dir=-66,veste='c',t=1.5,capo='tiara',dx={13,6,42},sx={11,-6,40},fascia='e',d=800}
A.flush(); A.fine()
