-- 640 566
local A=ars; local cos,sin,pi=math.cos,math.sin,math.pi; A.cx,A.cy=320,366
local function terra(X,Y,z) local a,b=(X-A.cx)/0.8660254,2*(Y+(z or 0)-A.cy); return (a+b)/2,(b-a)/2 end
A.stelle(30,640,220)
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
A.sala(160,{colonne=4,alto=122,n=7})
-- lamps hang from the beam
for _,q in ipairs{{-66,-149},{18,-149},{106,-149},{-149,-28},{-149,62}} do local X,Y=A.P(q[1],q[2],133); A.item(q[1]+q[2]-60,string.format('\\path[draw=linea,line width=0.8] (%.1f,%.1f) -- (%.1f,%.1f); \\path[fill=accento,opacity=0.18] (%.1f,%.1f) circle (15); \\path[fill=e5,draw=accento,line width=0.8] (%.1f,%.1f) circle (6.5); \\path[fill=chiaro] (%.1f,%.1f) circle (3);',X,Y,X,Y+34,X,Y+40,X,Y+40,X,Y+40)) end
-- the throne on its two steps
local kx,ky=-82,-14; A.box(kx-58,ky-62,0,116,124,9,'e',{dz=-400,t=-1}); A.box(kx-48,ky-48,9,92,96,9,'e',{dz=-390,t=-0.5}); A.trono(kx-8,ky,18,1.9,'+x')
A.persona{x=kx-4,y=ky,z=18+20,s=2.5,dir=4,veste='e',t=0.3,capo='corona',oro='c',posa='seduto',dx={16,5,36},sx={12,-6,30},fascia='c',d=40}
-- the three worlds he has to govern
for i,q in ipairs{{-96,92,'p',1.4},{-56,110,'c',0.6},{-14,128,'e',0.6}} do A.tornio(q[1],q[2],0,{{9,0},{4,6},{3.4,20},{8,28}},'p',{t=1,orli={1,4}}); A.palla(q[1],q[2],45,17.5,q[3],{t=q[4],d=q[1]+q[2]+60}); local X,Y=A.P(q[1],q[2],45); A.item(q[1]+q[2]+61,string.format('\\path[draw=accento,line width=1,rotate around={%d:(%.1f,%.1f)}] (%.1f,%.1f) ellipse (29 and 8);',-18+18*(i-1),X,Y,X,Y)) end
-- the pupil has asked for his gift
A.persona{x=66,y=10,s=2.5,dir=186,veste='p',t=2.3,capo='crocchia',chioma='e',posa='ginocchio',dx={15,4,38},sx={15,-3,40},fascia='e'}
-- those who wait to be heard
figurina(500,352,1.5,'e',0,-1,'velo',250,{velo='c4'}); figurina(544,372,1.5,'c',0,-1,'tiara',260,{chioma='p1'}); figurina(468,326,1.45,'p',1,-1,'velo',240,{velo='e3'})
A.flush(); A.fine()
