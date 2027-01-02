-- 640 570
local A=ars; local cos,sin,pi=math.cos,math.sin,math.pi; A.cx,A.cy=320,340
local function terra(X,Y,z) local a,b=(X-A.cx)/0.8660254,2*(Y+(z or 0)-A.cy); return (a+b)/2,(b-a)/2 end
A.nuvola(96,92,0.9); A.nuvola(210,160,0.5); A.nuvola(592,210,0.5)
A.sole(500,106,48)
A.isola(206,204,{fondo=92,seme=31})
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
-- the palace of the king of the demons
local tx,ty=terra(412,258); A.tempio(tx,ty,0,1.8,{m='p'})
-- the road to its steps
A.item(-8e5,'\\path[fill=p4,opacity=0.75] (380,314) .. controls (346,346) and (336,400) .. (340,488) -- (400,486) .. controls (392,420) and (404,370) .. (444,336) -- cycle;')
-- the young brahmin, seen from behind, with his staff and his bowl
local fx,fy=terra(362,380); local s=2.45
local at=A.persona{x=fx,y=fy,s=s,dir=-82,veste='p',t=2.3,capo='crocchia',chioma='e',dx={10,8,36},sx={9,-5,34},fascia='e'}
A.nastro({at(12,9,2),at(11,9,64)},1.9,'e',{t=0.6,d=500,curva=false}); 
-- the shadow on the ground has kept the crown
local FX,FY=A.P(fx,fy,0); local function om(l,u) return {FX+s*(l*0.42-u*0.75),FY+s*(l*0.74+u*0.40)} end
local pr={{11.6,0},{9.8,13},{7.6,26},{8.1,31},{9.3,37},{9,41.5},{5.8,44.8},{2.9,46.6},{2.9,48}}; for i=0,8 do local a=(-62+15*i)*pi/180; pr[#pr+1]={6.4*cos(a),54+6.4*sin(a)} end
for _,q in ipairs{{6.6,58.8},{8.6,59.6},{8.9,62},{6.2,67},{3.6,71.5},{1.5,74.6},{2.6,76},{3,77.8},{2,79.8},{0,80.6}} do pr[#pr+1]=q end
local o={} for _,q in ipairs(pr) do o[#o+1]=om(q[1],q[2]) end for i=#pr,1,-1 do o[#o+1]=om(-pr[i][1],pr[i][2]) end A.item(-7e5,'\\path[fill=p1,draw=accento,line width=1.1,line join=round] '..A.tikzpath(o,true)..';')
-- the people of a well governed kingdom
figurina(520,372,1.25,'c',0,-1,'velo',300,{velo='e4'}); figurina(560,350,1.2,'e',0,-1,'tiara',290)
local vx,vy=terra(488,392); A.vaso(vx,vy,0,1.2,{m='c',pieno='c4'})
A.palma(-96,62,0,2.1); A.cespo(-150,70,0,1.5); A.palma(-118,-20,0,1.7)
A.prato(190,188,30,{no={{40,40,110},{-20,120,80},{80,-60,120},{40,150,50}},seme=5})
A.flush(); A.fine()
