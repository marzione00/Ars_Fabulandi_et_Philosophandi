-- 640 620
local A=ars; local pi,cos,sin,sqrt=math.pi,math.cos,math.sin,math.sqrt; A.cx,A.cy=320,400
A.stelle(36,640,600)
local function da(X,Y) return (X-320)/1.732,-(X-320)/1.732,A.cy-Y end
-- the road of the sky, down which they come running
local P={{640,40},{600,52},{520,58},{440,84},{418,132},{480,178},{552,226},{540,296},{440,344},{330,384},{206,432},{150,440}}
local function strada(u) local n=#P-3; local t=u*n; local i=math.min(n-1,math.floor(t)); local v=t-i; local a,b,c,d=P[i+1],P[i+2],P[i+3],P[i+4]; local q={} for k=1,2 do q[k]=0.5*(2*b[k]+(c[k]-a[k])*v+(2*a[k]-5*b[k]+4*c[k]-d[k])*v*v+(3*b[k]-a[k]-3*c[k]+d[k])*v^3) end return q[1],q[2],3+34*u^1.2 end
do local l,r={},{} for i=0,40 do local u=i/40; local X,Y,w=strada(u); local X1,Y1=strada(math.min(1,u+0.01)); local X0,Y0=strada(math.max(0,u-0.01)); local dx,dy=X1-X0,Y1-Y0; local n=sqrt(dx*dx+dy*dy); l[#l+1]={X-dy/n*w*1.25,Y+dx/n*w*0.72}; r[#r+1]={X+dy/n*w*1.25,Y-dx/n*w*0.72} end for i=#r,1,-1 do l[#l+1]=r[i] end A.raw(A.pezzo(l,'c2','ciano',1,0.95)) end
-- the thousand, far away
local function caso(i,k) local v=math.sin(i*12.9898+k*78.233)*43758.5453; return v-math.floor(v) end
for b=0,3 do local t={e5={},c5={},e4={},p5={}}; local teste={} for i=b*18+1,b*18+18 do local u=0.01+0.60*i/72; local X,Y,w=strada(u); local k=0.22+0.72*u; X=X+(caso(i,1)-0.5)*w*1.5; Y=Y+(caso(i,2)-0.5)*w*0.8+2; local c=t[({'e5','c5','e4','p5'})[i%4+1]]; c[#c+1]=string.format('(%.0f,%.0f) -- (%.0f,%.0f) -- (%.0f,%.0f) -- cycle',X,Y-34*k,X-9*k,Y,X+9*k,Y); teste[#teste+1]=string.format('(%.0f,%.0f) circle (%.1f)',X,Y-37*k,5.5*k) end
  for _,c in ipairs{'p5','e4','c5','e5'} do A.item(-4000+b,string.format('\\path[fill=%s,draw=p1,line width=0.4] %s;',c,table.concat(t[c],' '))) end A.item(-3999.9+b,'\\path[fill=p5,draw=p1,line width=0.4] '..table.concat(teste,' ')..';') end
-- those who are nearest, each with a garland
local function corona(X,Y,r,d) local s=string.format('\\path[draw=e5,line width=%.1f] (%.1f,%.1f) ellipse (%.1f and %.1f);',r*0.3,X,Y,r*0.85,r); for i=0,9 do local a=i*pi/5; s=s..string.format('\\path[fill=%s,draw=linea,line width=0.4] (%.1f,%.1f) circle (%.1f);',i%2==0 and 'stella' or 'e5',X+r*0.85*cos(a),Y+r*sin(a),r*0.25) end A.item(d,s) end
for i,g in ipairs{{0.655,1.45,'c'},{0.755,1.75,'e'},{0.875,2.1,'p'}} do local X,Y,w=strada(g[1]); local x,y,z=da(X,Y+w*0.1); local s=g[2]; local d=2000+i*100
  local at=A.persona{x=x,y=y,z=z,s=s,dir=128,veste=g[3],t=g[3]=='p' and 1.5 or 0.6,capo='tiara',dx={15,4,46},sx={14,-5,50},fascia=g[3]=='c' and 'e' or 'c',d=d}
  A.nastro({at(-3,5,41),at(-13,8,47),at(-22,6,38),at(-32,9,45)},function(u) return s*(2.6-2.2*u) end,g[3]=='c' and 'e' or 'c',{t=1,d=d-1}); local p=at(19,2,47); local a,b=A.P(p[1],p[2],p[3]); corona(a,b,8.5*s,d+2) end
-- the hero
do local X,Y=146,330; for k=1,3 do A.raw(string.format('\\path[draw=accento,line width=1.1,opacity=%.2f] (%d,%d) circle (%d);',0.9-0.22*k,X,Y,90+12*k)) end A.raw(string.format('\\path[fill=e1,opacity=0.45] (%d,%d) circle (90); \\path[draw=accento,line width=1] (%d,%d) circle (90);',X,Y,X,Y))
  local x,y,z=da(146,436); A.nube(x,y,z,1.9,{t=-0.2,d=2400}); local at=A.persona{x=x,y=y,z=z+2,s=2.9,dir=-38,veste='c',t=0.9,capo='capelli',dx={9,9,29},sx={12,-7,40},fascia='e',d=2500}; A.arco(at(9,10,26),2.1,-38,2501) end
-- the king who looks upwards, beside the god
A.nuvola(470,566,2.7,{op=1})
do local x,y,z=da(500,566); A.persona{x=x,y=y,z=z,s=1.75,dir=150,veste='c',t=0.3,capo='corona',posa='seduto',dx={13,5,40},sx={12,-5,29},fascia='e',d=3100}
  x,y,z=da(424,572); A.persona{x=x,y=y,z=z,s=1.9,dir=150,veste='e',t=0.6,capo='corona',posa='seduto',dx={12,6,29},sx={12,-5,29},fascia='c',d=3200} end
A.flush(); A.fine()
