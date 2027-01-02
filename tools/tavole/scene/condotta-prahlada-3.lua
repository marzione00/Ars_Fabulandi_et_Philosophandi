-- 640 566
local A=ars; local cos,sin,pi=math.cos,math.sin,math.pi; A.cx,A.cy=320,420
local function terra(X,Y,z) local a,b=(X-A.cx)/0.8660254,2*(Y+(z or 0)-A.cy); return (a+b)/2,(b-a)/2 end
A.stelle(52,640,400)
-- a light figure for crowds, on the page: the silhouette of A.persona in few strokes; v=1 looks to the right, v=-1 to the left
local function figurina(X,Y,s,m,t,v,capo,d,o) o=o or {}; local K=1.2247*s; local pr={{11.6,0},{9.8,13},{7.6,26},{8.1,31},{9.3,37},{9,41.5},{5.8,44.6},{2.5,46.4},{2.4,49}}; local g={}
  local function tono(i) if o.bianco then return i==2 and 'c5' or 'chiaro' end return m..math.max(1,math.min(5,i+t)) end
  local function fascia(a,b,c) local p={} for _,q in ipairs(pr) do p[#p+1]={X+q[1]*a*K,Y-q[2]*s+7.9*s*math.sqrt(1-a*a)*(q[1]/11.6)} end for i=#pr,1,-1 do local q=pr[i]; p[#p+1]={X+q[1]*b*K,Y-q[2]*s+7.9*s*math.sqrt(1-b*b)*(q[1]/11.6)} end table.insert(p,1,{X+11.6*(a+b)/2*K,Y+7.9*s*math.sqrt(1-((a+b)/2)^2)}); g[#g+1]='\\path[fill='..c..',draw='..c..',line width=0.3] '..A.tikzpath(p,true)..';' end
  local op={} for i=1,#pr do op[#op+1]={X+pr[i][1]*K,Y-pr[i][2]*s+0.01} end for i=#pr,1,-1 do op[#op+1]={X-pr[i][1]*K,Y-pr[i][2]*s} end for i=1,7 do local a=pi+pi*i/8; op[#op+1]={X+11.6*K*cos(a),Y-7.9*s*sin(a)} end
  local hx,hy,r=X+v*1.1*s,Y-54.5*s,5.9*K*0.97
  if capo=='velo' then g[#g+1]=string.format('\\path[fill=%s,draw=linea,line width=0.7] (%.1f,%.1f) .. controls (%.1f,%.1f) and (%.1f,%.1f) .. (%.1f,%.1f) .. controls (%.1f,%.1f) and (%.1f,%.1f) .. (%.1f,%.1f) -- cycle;',o.velo or 'p3',hx-v*1.3*r,hy+3.1*r,hx-v*1.5*r,hy-2*r,hx+v*0.9*r,hy-2*r,hx+v*0.95*r,hy-0.2*r,hx+v*0.6*r,hy+1.4*r,hx+v*0.5*r,hy+2*r,hx+v*0.2*r,hy+3.1*r) end
  fascia(-1,-0.5,tono(2)); fascia(-0.5,0.1,tono(3)); fascia(0.1,0.72,tono(4)); fascia(0.72,1,tono(3)); g[#g+1]='\\path[draw='..(o.line or 'linea')..',line width=0.8,line join=round] '..A.tikzpath(op,true)..';'
  if capo=='velo' then g[#g+1]=string.format('\\path[fill=%s,draw=linea,line width=0.7] (%.1f,%.1f) .. controls (%.1f,%.1f) and (%.1f,%.1f) .. (%.1f,%.1f) -- (%.1f,%.1f) .. controls (%.1f,%.1f) .. (%.1f,%.1f) -- cycle;',o.velo or 'p3',hx-v*1.35*r,hy+2.9*r,hx-v*1.7*r,hy-2*r,hx+v*0.6*r,hy-1.9*r,hx+v*0.75*r,hy-0.75*r,hx-v*0.1*r,hy-0.5*r,hx-v*0.5*r,hy+0.8*r,hx-v*0.1*r,hy+2.7*r); g[#g+1]=string.format('\\path[fill=p4,draw=linea,line width=0.6] (%.1f,%.1f) circle (%.1f);',hx+v*0.28*r,hy+0.1*r,r*0.74)
  else g[#g+1]=string.format('\\path[fill=p4,draw=linea,line width=0.7] (%.1f,%.1f) circle (%.1f); \\path[fill=%s,draw=linea,line width=0.6] (%.1f,%.1f) .. controls (%.1f,%.1f) and (%.1f,%.1f) .. (%.1f,%.1f) -- cycle; \\path[draw=e5,line width=%.1f] (%.1f,%.1f) -- (%.1f,%.1f); \\path[fill=c5] (%.1f,%.1f) circle (%.1f);',hx,hy,r,o.chioma or 'e1',hx-v*0.75*r,hy+0.8*r,hx-v*1.9*r,hy-0.7*r,hx-v*0.2*r,hy-2*r,hx+v*0.75*r,hy-0.72*r,2.2*s,hx-v*0.72*r,hy-0.95*r,hx+v*0.72*r,hy-0.80*r,hx+v*0.85*r,hy-0.9*r,1.5*s) end
  local a=string.format('(%.1f,%.1f) .. controls (%.1f,%.1f) .. (%.1f,%.1f)',X+v*2*s,Y-37*s,X+v*5*s,Y-25*s,X+v*17*s,Y-31*s); g[#g+1]=string.format('\\path[draw=linea,line width=%.1f,line cap=round] %s; \\path[draw=p4,line width=%.1f,line cap=round] %s;',4.9*s,a,3.9*s,a)
  A.item(d,table.concat(g)) end
local kx,ky=terra(146,412)
-- the road of those who leave
local function via(u) local a,b,c,d={176,402},{760,620},{622,36},{206,128}; local v=1-u; local function q(i) return v^3*a[i]+3*v*v*u*b[i]+3*v*u*u*c[i]+u^3*d[i] end return q(1),q(2) end
A.isola(210,122,{x=-10,y=22,fondo=70,seme=9}); 
for k,w in ipairs{1,0.6} do local L,R={}, {} for i=0,40 do local u=i/40; local X,Y=via(u); local X2,Y2=via(u+0.01); local nx,ny=-(Y2-Y),(X2-X); local n=math.sqrt(nx*nx+ny*ny); local h=w*(5+25*(1-u)^0.8*math.min(1,u*6+0.1)); L[#L+1]={X+nx/n*h,Y+ny/n*h*0.55}; R[#R+1]={X-nx/n*h,Y-ny/n*h*0.55} end local p={} for _,q in ipairs(L) do p[#p+1]=q end for i=#R,1,-1 do p[#p+1]=R[i] end A.item(kx+ky+61+k*0.1,'\\path[fill='..(k==1 and 'c3' or 'c4')..',opacity='..(k==1 and 0.6 or 0.45)..(k==1 and ',draw=c5,line width=0.8' or '')..'] '..A.tikzpath(p,true)..';') end
-- the young brahmin, already far away
local ix,iy=terra(150,142); A.isola(58,58,{x=ix,y=iy,fondo=44,seme=5,n=18}); A.persona{x=ix,y=iy,s=1.15,dir=200,veste='p',t=2.3,capo='crocchia',dx={10,4,34},sx={9,-5,30},fascia='e'}
-- Prahlāda on his throne
A.trono(kx,ky,0,2.3,'+x'); A.persona{x=kx+4,y=ky,z=24,s=2.9,dir=14,veste='e',t=0.1,capo='corona',oro='c',posa='seduto',dx={12,5,29},sx={12,-5,31},d=kx+ky+60}
-- the shadows made of light: Conduct, Law, Truth, Good Deeds, Strength, and last Śrī
local luce={{0.905,0.72},{0.79,0.92},{0.665,1.12},{0.545,1.3},{0.335,1.85}}
for i,q in ipairs(luce) do local X,Y=via(q[1]); local s=q[2]; A.item(300+Y-0.5,string.format('\\path[fill=c5,opacity=0.16] (%.1f,%.1f) ellipse (%.1f and %.1f);',X,Y-29*s,25*s,40*s)); figurina(X,Y+2,s,'c',i==5 and 3 or 1,(i==5 or i==4) and 1 or -1,'velo',300+Y,{velo=i==5 and 'c5' or 'c5',line=i==5 and 'c3' or 'chiaro',bianco=i==5}) end
local X,Y=via(0.165); local x,y=terra(X,Y+2); for k=0,2 do A.item(700-k,string.format('\\path[draw=accento,line width=%.1f,opacity=%.2f] (%.1f,%.1f) circle (%.1f);',1.3-0.3*k,0.95-0.25*k,X,Y-66,56+11*k)) end A.item(697,string.format('\\path[fill=chiaro,opacity=0.13] (%.1f,%.1f) circle (56);',X,Y-66))
A.persona{x=x,y=y,s=2.25,dir=-30,veste='e',t=0.9,capo='tiara',oro='c',chioma='p',dx={12,6,34},sx={11,-6,34},fascia='c',d=900}
A.flush(); A.fine()
