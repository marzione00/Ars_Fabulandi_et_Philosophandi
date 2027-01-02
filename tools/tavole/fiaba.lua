-- The figures of the plates: people, animals, trees, houses, sky. Every body is one drawing made of few smooth shapes.
-- Space: x down to the right, y down to the left, z up. A body facing '+x' looks down to the right, '+y' down to the left,
-- '-x' up to the left, '-y' up to the right. Materials: 'p' stone, 'e' coral, 'c' ice.
local A=dofile('ars.lua'); ars=A
local pi,cos,sin,sqrt,abs,floor,max,min=math.pi,math.cos,math.sin,math.sqrt,math.abs,math.floor,math.max,math.min
local L,V=A.norm(A.L),A.norm{1,1,1}
local lx,ly,lv=0.2267,-0.5237,0.8215 -- the light on the page: to the right, up, towards the reader
local K=1.2247 -- a sphere of radius r is a disc of radius r*K
local fm=function(v) return string.format('%.2f',v) end
local function soglia(k,t) return (k-0.35-(t or 0))/5.1 end -- from which light on the tone is k
local function dot(a,b) return a[1]*b[1]+a[2]*b[2]+a[3]*b[3] end
local function cross(a,b) return {a[2]*b[3]-a[3]*b[2],a[3]*b[1]-a[1]*b[3],a[1]*b[2]-a[2]*b[1]} end
local function hull(p) table.sort(p,function(a,b) if a[1]~=b[1] then return a[1]<b[1] end return a[2]<b[2] end)
  local function half(i0,i1,st) local h={} for i=i0,i1,st do local q=p[i]
      while #h>1 and (h[#h][1]-h[#h-1][1])*(q[2]-h[#h-1][2])-(h[#h][2]-h[#h-1][2])*(q[1]-h[#h-1][1])<=0 do h[#h]=nil end h[#h+1]=q end h[#h]=nil return h end
  local a,b=half(1,#p,1),half(#p,1,-1); for _,q in ipairs(b) do a[#a+1]=q end return a end
local function pezzo(pts,fill,line,w,op) return '\\path['..(fill and 'fill='..fill or '')..(line and ((fill and ',' or '')..'draw='..line..',line width='..(w or 0.8)) or '')..(op and ',opacity='..op or '')..'] '..A.tikzpath(pts,true)..';' end
local function tocca(d,s) A.item(d,s) end
A.hull,A.pezzo=hull,pezzo
-- direction words
local DIR={['+x']={1,0},['-x']={-1,0},['+y']={0,1},['-y']={0,-1}}
local function verso(d) if type(d)=='number' then local a=d*pi/180; return {cos(a),sin(a)} end return DIR[d or '+x'] end
A.verso=verso

-- an ellipsoid: half axes a (along the heading), b (across), c (up); o.dir heading, o.su lifts its nose by degrees
function A.uovo(x,y,z,a,b,c,m,o) o=o or {}; local h=verso(o.dir); local e=(o.su or 0)*pi/180
  local U={h[1]*cos(e),h[2]*cos(e),sin(e)}; local W={-h[2],h[1],0}; local Z=cross(U,W)
  local function inv(v) return {dot(U,v)/a,dot(W,v)/b,dot(Z,v)/c} end
  local function mp(q) local p={} for i=1,3 do p[i]=({x,y,z})[i]+a*q[1]*U[i]+b*q[2]*W[i]+c*q[3]*Z[i] end local X,Y=A.P(p[1],p[2],p[3]); return {X,Y} end
  -- the silhouette is the great circle orthogonal to the view, in the space where the body is a unit sphere
  local vu=A.norm{a*dot(U,V),b*dot(W,V),c*dot(Z,V)}; -- points whose normal M^-T q meets V: q . M^-1 V = 0
  vu=A.norm(inv(V)); local lu=A.norm(inv(L))
  local function base(n) local t=abs(n[3])<0.9 and {0,0,1} or {1,0,0}; local p=A.norm(cross(n,t)); return p,cross(n,p) end
  local p,q=base(vu); local sil={} for i=0,35 do local w=i*pi/18; sil[#sil+1]={p[1]*cos(w)+q[1]*sin(w),p[2]*cos(w)+q[2]*sin(w),p[3]*cos(w)+q[3]*sin(w)} end
  local s={}; local all={} for i,u in ipairs(sil) do all[i]=mp(u) end
  s[1]=pezzo(hull(all),m..'1',o.line==nil and 'linea' or o.line,o.w or 0.8,o.op)
  local pl,ql=base(lu)
  for k=2,min(5,o.max or 5) do local th=soglia(k,o.t); if th<0.985 then local pts={}
      if th>-1 then local r=sqrt(max(0,1-th*th)); for i=0,27 do local w=i*pi/14; pts[#pts+1]=mp{lu[1]*th+r*(pl[1]*cos(w)+ql[1]*sin(w)),lu[2]*th+r*(pl[2]*cos(w)+ql[2]*sin(w)),lu[3]*th+r*(pl[3]*cos(w)+ql[3]*sin(w))} end end
      for _,u in ipairs(sil) do if dot(u,lu)>=th then pts[#pts+1]=mp(u) end end
      if #pts>2 then s[#s+1]=pezzo(hull(pts),m..k,nil,nil,o.op) end end end
  if o.solo then return table.concat(s) end
  tocca(o.d or (x+y+z),table.concat(s)) end
function A.palla(x,y,z,r,m,o) return A.uovo(x,y,z,r,r,r,m,o) end

-- a turned body: profile {{radius,height},...} from the bottom up, in few bands
function A.tornio(x,y,z,pr,m,o) o=o or {}; local s={}; local st=6
  for j=1,#pr-1 do local r0,z0,r1,z1=pr[j][1],pr[j][2],pr[j+1][1],pr[j+1][2]; local dr,dz=r1-r0,z1-z0; local n=sqrt(dr*dr+dz*dz)
    if n>0 then local run=nil; local function chiudi(b) if run then local t={} for w=run.a,b,st do local u=w*pi/180; t[#t+1]={x+r0*cos(u),y+r0*sin(u),z+z0} end
          for w=b,run.a,-st do local u=w*pi/180; t[#t+1]={x+r1*cos(u),y+r1*sin(u),z+z1} end s[#s+1]=pezzo(t,m..run.k,m..run.k,0.35,o.op) end run=nil end
      for w=-135,219,st do local u=(w+st/2)*pi/180; local nn={dz/n*cos(u),dz/n*sin(u),-dr/n}; local vis=dot(nn,V)>-0.01
        local k=vis and max(1,min(5,floor(0.35+max(0,dot(nn,L))*5.1+(o.t or 0)))) or nil
        if not run or run.k~=k then if run then chiudi(w) end if k then run={a=w,k=k} end end end chiudi(225) end end
  local l,r={}, {}
  for j=1,#pr do local a,b=pr[max(1,j-1)],pr[min(#pr,j+1)]; local dr,dz=b[1]-a[1],b[2]-a[2]; local q=dz~=0 and dr/(dz*sqrt(2)) or 9; if abs(q)<=1 then local d=math.acos(q); local R,h=pr[j][1],pr[j][2]
      l[#l+1]={x+R*cos(pi/4+d),y+R*sin(pi/4+d),z+h}; r[#r+1]={x+R*cos(pi/4-d),y+R*sin(pi/4-d),z+h} end end
  if o.line~=false then for _,g in ipairs{l,r} do if #g>1 then s[#s+1]='\\path[draw='..(o.line or 'linea')..',line width='..(o.w or 0.8)..'] '..A.tikzpath(g)..';' end end
    for _,j in ipairs(o.orli or {1}) do local g={} for w=-45,135,6 do g[#g+1]={x+pr[j][1]*cos(w*pi/180),y+pr[j][1]*sin(w*pi/180),z+pr[j][2]} end s[#s+1]='\\path[draw='..(o.line or 'linea')..',line width='..(o.w or 0.8)..'] '..A.tikzpath(g)..';' end end
  if o.solo then return table.concat(s) end
  tocca(o.d or (x+y+z+pr[#pr][2]/2),table.concat(s)) end

-- a ribbon with the light of a tube: points in space (or on the page), thickness a number or a function of 0..1
local function liscia(p,n) local r={} local function g(i) return p[max(1,min(#p,i))] end
  for i=1,#p-1 do local a,b,c,d=g(i-1),g(i),g(i+1),g(i+2) for k=0,n-1 do local t=k/n; local q={} for j=1,#b do q[j]=0.5*((2*b[j])+(-a[j]+c[j])*t+(2*a[j]-5*b[j]+4*c[j]-d[j])*t*t+(-a[j]+3*b[j]-3*c[j]+d[j])*t*t*t) end r[#r+1]=q end end r[#r+1]=p[#p]; return r end
A.liscia=liscia
function A.nastro(pts,w,m,o) o=o or {}; if o.curva~=false and #pts>2 then pts=liscia(pts,o.n or 8) end
  local q={} for i,p in ipairs(pts) do if p[3] then local X,Y=A.P(p[1],p[2],p[3]); q[i]={X,Y} else q[i]={p[1],p[2]} end end
  local rag=function(u) return (type(w)=='function' and w(u) or w)*K end
  local N0=#q; local rr={} for i=1,N0 do rr[i]=rag((i-1)/(N0-1)) end
  if not o.netto then local function dir(a,b) local dx,dy=a[1]-b[1],a[2]-b[2]; local n=sqrt(dx*dx+dy*dy); if n<1e-6 then return 0,-1 end return dx/n,dy/n end
    local q2,r2={}, {}; local ax,ay=dir(q[1],q[2]); for k=4,1,-1 do local u=k*pi/8; q2[#q2+1]={q[1][1]+ax*rr[1]*sin(u),q[1][2]+ay*rr[1]*sin(u)}; r2[#r2+1]=rr[1]*cos(u) end
    for i=1,N0 do q2[#q2+1]=q[i]; r2[#r2+1]=rr[i] end
    local bx,by=dir(q[N0],q[N0-1]); for k=1,4 do local u=k*pi/8; q2[#q2+1]={q[N0][1]+bx*rr[N0]*sin(u),q[N0][2]+by*rr[N0]*sin(u)}; r2[#r2+1]=rr[N0]*cos(u) end q,rr=q2,r2 end
  local N=#q; local nx,ny={}, {}
  for i=1,N do local a,b=q[max(1,i-1)],q[min(N,i+1)]; local dx,dy=b[1]-a[1],b[2]-a[2]; local n=sqrt(dx*dx+dy*dy); if n<1e-6 then n=1 end nx[i],ny[i]=-dy/n,dx/n end
  local function lato(f) local t={} for i=1,N do local s=f(i); t[i]={q[i][1]+nx[i]*rr[i]*s,q[i][2]+ny[i]*rr[i]*s} end return t end
  local s={}
  local a,b=lato(function() return 1 end),lato(function() return -1 end); local g={}
  for i=1,N do g[#g+1]=a[i] end for i=N,1,-1 do g[#g+1]=b[i] end
  s[1]=pezzo(g,m..max(1,min(5,1+(o.base or 0))),o.line==nil and 'linea' or o.line,o.w or 0.8,o.op)
  for k=2+(o.base or 0),5 do local th=soglia(k,o.t); local s0,s1={}, {}; local viva=false
    for i=1,N do local nl=nx[i]*lx+ny[i]*ly; local M=sqrt(nl*nl+lv*lv); local st=nl/M; if th>=M then s0[i],s1[i]=st,st else local d=math.acos(th/M); local c=math.asin(max(-1,min(1,st))); s0[i],s1[i]=sin(max(-pi/2,c-d)),sin(min(pi/2,c+d)); viva=true end end
    if viva then local t={} for i=1,N do t[#t+1]={q[i][1]+nx[i]*rr[i]*s0[i]*0.97,q[i][2]+ny[i]*rr[i]*s0[i]*0.97} end for i=N,1,-1 do t[#t+1]={q[i][1]+nx[i]*rr[i]*s1[i]*0.97,q[i][2]+ny[i]*rr[i]*s1[i]*0.97} end s[#s+1]=pezzo(t,m..k,nil,nil,o.op) end end
  if o.solo then return table.concat(s) end
  local d=o.d if not d then d=0 for _,p in ipairs(pts) do d=d+(p[3] and p[1]+p[2]+p[3] or 0) end d=d/#pts end
  tocca(d,table.concat(s)) end

-- a flat leaf, feather or flame: an outline of points, with its middle line
function A.foglia(p,q,w,tone,o) o=o or {}; local a,b={A.P(p[1],p[2],p[3])},{A.P(q[1],q[2],q[3])}; local dx,dy=b[1]-a[1],b[2]-a[2]; local n=sqrt(dx*dx+dy*dy); local ux,uy=dx/n,dy/n; local t={}
  local c=o.piega or 0
  for i=0,12 do local u=i/12; local r=w*sin(pi*u^0.8); local cu=c*sin(pi*u); t[#t+1]={a[1]+dx*u-uy*(r+cu),a[2]+dy*u+ux*(r+cu)} end
  for i=11,1,-1 do local u=i/12; local r=w*sin(pi*u^0.8); local cu=c*sin(pi*u); t[#t+1]={a[1]+dx*u-uy*(cu-r),a[2]+dy*u+ux*(cu-r)} end
  local s=pezzo(t,tone,o.line==nil and 'linea' or o.line,o.w or 0.6,o.op); if o.nervo then local m={} for i=0,10 do local u=i/10; local cu=c*sin(pi*u); m[#m+1]={a[1]+dx*u-uy*cu,a[2]+dy*u+ux*cu} end s=s..'\\path[draw='..o.nervo..',line width=0.5] '..A.tikzpath(m)..';' end
  if o.solo then return s end tocca(o.d or (p[1]+p[2]+p[3]+q[1]+q[2]+q[3])/2,s) end

---------------------------------------------------------------- people
-- persona{x=,y=,z=,s=1,dir='+x',veste='p',capo='corona|crocchia|rasato|capelli|velo|turbante|tiara',posa='ritto|seduto|ginocchio',
--   dx={forward,side,up} hand on the near side, sx={...} far hand, in units of the figure; anima=true pale light body}
function A.persona(o) local x,y,z,s=o.x,o.y,o.z or 0,o.s or 1; local h=verso(o.dir); local m=o.veste or 'p'; local t=o.t or 0
  local lat={-h[2],h[1]}; if lat[1]+lat[2]<0 then lat={h[2],-h[1]} end -- the near side
  local function at(f,l,u) return {x+s*(f*h[1]+l*lat[1]),y+s*(f*h[2]+l*lat[2]),z+s*u} end
  local seduto=o.posa=='seduto'; local gin=o.posa=='ginocchio'; local acqua=o.posa=='acqua'; local pari=h[1]+h[2]
  local giu=seduto and 21 or gin and 13 or 0; local pel=o.pelle or 'p'; local tp=o.tp or (pel=='p' and 1.3 or 0)
  local g={}; local function add(c) g[#g+1]=c end
  local sp=39-giu
  local function braccio(hand,side,near) if not hand then return end local a=at(0,side*6.2,sp-1); local b=at(hand[1],hand[2],hand[3]-giu*(o.manoferma and 0 or 1)); local e={} for i=1,3 do e[i]=(a[i]+b[i])/2 end e[3]=e[3]-2.2*s
    add(A.nastro({a,e,b},function(u) return s*(2.5-0.9*u) end,pel,{solo=true,t=tp,line=o.line})) end
  braccio(o.sx,-1)
  if seduto then add(A.uovo(x+h[1]*3*s,y+h[2]*3*s,z+4.6*s,13*s,13.5*s,5*s,m,{dir=o.dir,solo=true,t=t}))
    add(A.nastro({at(3,-11,4),at(12,-3,3.2),at(11,8,3.4)},3.3*s,m,{solo=true,t=t}))
  elseif gin then add(A.uovo(x-h[1]*3*s,y-h[2]*3*s,z+5*s,13*s,8.5*s,6*s,m,{dir=o.dir,solo=true,t=t})) end
  local base=(seduto or gin) and {{9.4,4},{8.2,10},{7.9,13},{9.2,18},{9.0,20.5},{5.8,23.6},{2.6,25.4},{2.4,27.4}} or {{11.6,0},{11.9,2},{9.6,14},{7.6,26},{8.0,31},{9.3,37},{9.0,41.5},{5.8,44.6},{2.6,46.4},{2.4,48.4}}
  if acqua then z=z-24*s; base={{7.8,24},{8.0,31},{9.3,37},{9.0,41.5},{5.8,44.6},{2.6,46.4},{2.4,48.4}} end
  local pr={} for i,p in ipairs(base) do pr[i]={p[1]*s*(o.largo or 1),p[2]*s+((gin) and 8*s or 0)} end
  add(A.tornio(x,y,z,pr,m,{solo=true,t=t,orli=(seduto or gin or acqua) and {} or {1}}))
  if o.fascia then local f=(seduto or gin) and 12 or 25.5; add(A.tornio(x,y,z+(gin and 8*s or 0),{{8.1*s,f*s},{8.3*s,(f+3)*s}},o.fascia,{solo=true,t=1,orli={1,2},w=0.5})) end
  local hz=(54.2-giu+((gin) and 0 or 0))*s; if gin then hz=41.6*s end if seduto then hz=33.4*s end
  local hx,hy=x+h[1]*1.0*s,y+h[2]*1.0*s
  local capo=o.capo or 'capelli'; local cr=o.chioma or 'e'; local tc=o.tc or (cr=='e' and -2 or -1)
  local velo; if capo=='velo' then velo=A.tornio(hx-h[1]*2.0*s,hy-h[2]*2.0*s,z+hz,{{8.2*s,-19*s},{8.6*s,-10*s},{7.9*s,-2*s},{7.2*s,3*s},{4.8*s,6.6*s},{0,8*s}},cr,{solo=true,t=o.tc or 0}); if pari>-0.2 then add(velo) end end
  add(A.palla(hx,hy,z+hz,5.9*s,pel,{solo=true,t=tp}))
  if velo and pari<=-0.2 then add(velo) end
  local bx,by=hx-h[1]*1.3*s,hy-h[2]*1.3*s
  if capo=='capelli' or capo=='corona' or capo=='tiara' or capo=='crocchia' or capo=='lunghi' then
    -- the hair is the part of the head away from the face: a cap cut by a plane
    local cap={} for i=0,40 do local u=i*pi/20; local X,Y=A.P(bx,by,z+hz+1.5*s); cap[#cap+1]={X+6.2*K*s*cos(u),Y+6.2*K*s*sin(u)} end
    local f2={(h[1]-h[2])*0.7071,(h[1]+h[2])*0.408+0.62}; local n=sqrt(f2[1]^2+f2[2]^2); f2={f2[1]/n,f2[2]/n}; local X,Y=A.P(hx,hy,z+hz); local cut={} -- keep the points behind the line of the face
    for _,p in ipairs(cap) do local d=(p[1]-X)*f2[1]+(p[2]-Y)*f2[2]; local lim=(o.fronte or -0.6)*s; if d>lim then p={p[1]-(d-lim)*f2[1],p[2]-(d-lim)*f2[2]} end cut[#cut+1]=p end
    add(pezzo(hull(cut),cr..max(1,min(5,floor(3+tc))),'linea',0.7)); if capo=='lunghi' then local ch=(A.nastro({at(-4,-1,sp+15),at(-7.5,0,sp+6),at(-8.5,0,sp-(acqua and 3 or 8)),at(-9,1,sp-(acqua and 10 or 20))},function(u) return s*(3.6-2.2*u) end,cr,{solo=true,t=tc+0.5})); if pari>1.1 then table.insert(g,1,ch) else add(ch) end end end
  if capo=='crocchia' then add(A.palla(hx-h[1]*2*s,hy-h[2]*2*s,z+hz+7.6*s,3.0*s,cr,{solo=true,t=tc+1})) end
  if capo=='corona' then add(A.tornio(hx-h[1]*0.6*s,hy-h[2]*0.6*s,z+hz+3.0*s,{{5.4*s,0},{5.9*s,2.2*s},{4.0*s,6*s},{2.2*s,9.5*s},{0.9*s,11.2*s},{1.5*s,12.8*s},{0,14.4*s}},o.oro or 'e',{solo=true,t=1.6,orli={1,2}})) end
  if capo=='tiara' then add(A.tornio(hx,hy,z+hz+2.6*s,{{5.8*s,0},{6.1*s,2.6*s}},o.oro or 'e',{solo=true,t=1.6,orli={1,2}})); add(A.palla(hx+h[1]*5*s,hy+h[2]*5*s,z+hz+6*s,1.3*s,'c',{solo=true,t=2})) end
  if capo=='turbante' then add(A.uovo(hx-h[1]*0.8*s,hy-h[2]*0.8*s,z+hz+4.2*s,7.2*s,7.0*s,4.2*s,cr,{solo=true,t=o.tc or 1,dir=o.dir})) end
  if o.barba then local b=at(5.2,0,hz/s-3.2); add(A.nastro({b,at(6.4,0.6,hz/s-9),at(5.6,0.8,hz/s-14)},function(u) return s*(3.2-2.6*u) end,o.barba,{solo=true,t=1})) end
  braccio(o.dx,1)
  if o.extra then add(o.extra(at)) end
  local str=table.concat(g); if o.op then str='\\begin{scope}[opacity='..o.op..',transparency group]'..str..'\\end{scope}' end
  if acqua then local X,Y=A.P(x,y,z+24*s); for k=1,3 do tocca((o.d or (x+y+z+44*s))+0.1*k,string.format('\\path[draw=c4,line width=%.1f,opacity=%.2f] (%.1f,%.1f) %s (%.1f and %.1f);',1.3-0.3*k,0.95-0.2*k,X+(7+k*5)*K*s*(k==1 and 1 or 1),Y,'arc[start angle=0,end angle=180,x radius='..fm((7+k*5)*K*s)..',y radius='..fm((7+k*5)*K*s*0.5)..']',0,0):gsub(' %(0%.0 and 0%.0%)','')) end end
  tocca(o.d or (x+y+z+20*s),str); return at end

---------------------------------------------------------------- animals
-- each returns at(f,l,u): a point of its body (forward, near side, up)
local function corpo(o) local s=o.s or 1; local h=verso(o.dir); local lat={-h[2],h[1]}; if lat[1]+lat[2]<0 then lat={h[2],-h[1]} end; local x,y,z=o.x,o.y,o.z or 0
  local g={}; local function at(f,l,u) return {x+s*(f*h[1]+l*lat[1]),y+s*(f*h[2]+l*lat[2]),z+s*u} end
  local function add(c) g[#g+1]=c end
  local function uovo(f,l,u,a,b,c,m,q) q=q or {}; q.solo=true; q.dir=o.dir; local p=at(f,l,u); add(A.uovo(p[1],p[2],p[3],a*s,b*s,c*s,m,q)) end
  local function nastro(p,w,m,q) q=q or {}; q.solo=true; local r={} for i,v in ipairs(p) do r[i]=at(v[1],v[2],v[3]) end add(A.nastro(r,type(w)=='function' and function(u) return s*w(u) end or w*s,m,q)) end
  local function fine() tocca(o.d or (x+y+z+12*s),table.concat(g)) end
  return at,add,uovo,nastro,fine,s end
local function zampe(nastro,m,t,list,top,w) for _,p in ipairs(list) do nastro({{p[1],p[2],top},{p[1]+(p[3] or 0),p[2],top*0.5},{p[1]+(p[4] or 0),p[2],1.5}},function(u) return w*(1.25-0.45*u) end,m,{t=t}) end end
function A.elefante(o) local at,add,uovo,nastro,fine,s=corpo(o); local m=o.m or 'p'; local t=o.t or 0.6
  zampe(nastro,m,t-0.8,{{-17,-8},{15,-8}},20,5); uovo(0,0,31,27,15.5,16.5,m,{t=t}); nastro({{-26,0,36},{-30,1,26},{-29,2,15}},function(u) return 1.6-0.6*u end,m,{t=t})
  zampe(nastro,m,t,{{-16,8},{16,8}},20,5.4)
  uovo(29,0,40,11.5,10.5,12,m,{t=t}); nastro({{38,1,38},{46,2,30},{47,2,18},{44,2,9},{49,3,4}},function(u) return 4.6-2.9*u end,m,{t=t})
  nastro({{35,6,33},{43,8,29},{48,8,31}},function(u) return 1.7-1.2*u end,'p',{t=3})
  uovo(23,9,38,8.5,2.6,11,m,{t=t-0.7}); if o.gualdrappa then end fine(); return at end
function A.bue(o) local at,add,uovo,nastro,fine,s=corpo(o); local m=o.m or 'p'; local t=o.t or 0.8; local mg=o.magro and 0.74 or 1
  zampe(nastro,m,t-0.8,{{-14,-5,-1,1},{12,-5}},15,2.5*mg); uovo(0,0,20,19,8.6*mg,8.8*mg,m,{t=t}); uovo(10,0,27,7,5*mg,5.5*mg,m,{t=t}); nastro({{-18,0,23},{-21,1,15},{-20,2,7}},function(u) return 1.1 end,m,{t=t}); 
  zampe(nastro,m,t,{{-13,5,-1,1},{13,5}},15,2.7*mg)
  nastro({{13,0,25},{19,0,(o.testa or 28)},{23,0,(o.testa or 28)+1}},function(u) return (6.5-2*u)*mg^0.5 end,m,{t=t}); uovo(27,0,(o.testa or 28)+0.5,7.5,4.3,4.6,m,{t=t,su=-28}); 
  local q=(o.testa or 28)+4; nastro({{24,-2,q},{24,-6,q+4},{26,-6,q+10}},function(u) return 1.3-0.9*u end,'p',{t=3}); nastro({{24,2,q},{24,6,q+4},{26,6,q+10}},function(u) return 1.3-0.9*u end,'p',{t=3}); uovo(21.5,5.5,q-1.5,1.6,3.4,1.5,m,{t=t-0.5}); fine(); return at end
function A.cavallo(o) local at,add,uovo,nastro,fine,s=corpo(o); local m=o.m or 'c'; local t=o.t or 0.5
  zampe(nastro,m,t-0.8,{{-15,-4,2,-3},{13,-4,3,o.corsa and 12 or 0}},20,2.3); uovo(0,0,26,18.5,7.4,8,m,{t=t}); nastro({{-17,0,30},{-24,0,26},{-26,1,14}},function(u) return 2.8-1.6*u end,o.criniera or 'e',{t=-1})
  zampe(nastro,m,t,{{-15,4,-2,o.corsa and -12 or -1},{14,4,1,0}},20,2.5)
  nastro({{12,0,29},{19,0,40},{24,0,47}},function(u) return 6.2-2.4*u end,m,{t=t}); uovo(29,0,45.5,8.2,3.4,3.9,m,{t=t,su=-38}); nastro({{9,0,35},{15,0,45},{22,0,52}},function(u) return 2.6-0.8*u end,o.criniera or 'e',{t=-1}); nastro({{24,1.6,49},{24.5,2,54}},function(u) return 1.5-1.1*u end,m,{t=t,curva=false}); fine(); return at end
function A.sciacallo(o) local at,add,uovo,nastro,fine,s=corpo(o); local m=o.m or 'e'; local t=o.t or -0.4
  nastro({{-9,0,4},{-16,3,3},{-20,6,8}},function(u) return 1.6+2.2*sin(pi*u) end,m,{t=t})
  nastro({{6,-3,16},{7,-3,8},{8,-3,1.2}},1.5,m,{t=t-0.8}); uovo(-4,0,8,9,6.4,7.6,m,{t=t}); nastro({{-5,0,10},{1,0,18},{5,0,25}},function(u) return 6.6-1.8*u end,m,{t=t}); nastro({{6,3,17},{7.5,3,8},{9,3,1.2}},1.7,m,{t=t})
  uovo(8,0,28,5.2,4.6,4.5,m,{t=t}); nastro({{10,0,27.5},{17,0,25}},function(u) return 2.7-1.5*u end,m,{t=t,curva=false}); for _,l in ipairs{-2.6,2.6} do local a,b=at(6,l,31),at(5,l*1.3,38.5); add(A.foglia(a,b,1.9*s*K,m..'2',{solo=true})) end fine(); return at end
function A.uccello(o) local at,add,uovo,nastro,fine,s=corpo(o); local m=o.m or 'e'; local t=o.t or 1
  for k=-1,1 do local a,b=at(-6,k,7),at(-22,k*4,4-3*abs(k)+2); add(A.foglia(a,b,2.6*s,m..(3+(k==0 and 1 or 0)),{solo=true})) end
  uovo(0,0,8,8.5,5,5.4,m,{t=t,su=18}); nastro({{5,0,11},{8,0,16}},function(u) return 3.4-0.6*u end,m,{t=t,curva=false}); uovo(8.6,0,17.6,3.6,3.2,3.3,m,{t=t}); local b=at(11.5,0,17.3); add(A.foglia(b,at(17,0,15.8),1.5*s,'p5',{solo=true}))
  if o.ali then for _,l in ipairs{-1,1} do for k=0,4 do local a=at(3-k*2.2,l*3,11); add(A.foglia(a,at(-2-k*5,l*(26-k*3.5),24-k*3),3*s,m..(l>0 and 4 or 3),{solo=true})) end end else add(A.foglia(at(5,4.6,11),at(-11,5,6),3.6*s,m..'3',{solo=true,nervo='linea'})) end
  if o.cresta then for k=-1,1 do local a,b=at(8,0,20.5),at(5+k*2.4,0,27+k); add(A.foglia(a,b,0.9*s,m..'5',{solo=true})) end end
  if o.zampe~=false then nastro({{0.5,1.5,3},{1,1.5,0}},0.6,'p',{t=1,curva=false}); nastro({{1.5,-1.5,3},{2,-1.5,0}},0.6,'p',{t=1,curva=false}) end fine(); return at end
-- a snake along points of space; with its hood open when o.cappuccio
function A.serpente(pts,o) o=o or {}; local m=o.m or 'c'; local w=o.w or 7; local p=liscia(pts,o.n or 10); local N=#p; local k=o.pezzi or 6
  for j=1,k do local a,b=floor((j-1)*(N-1)/k)+1,floor(j*(N-1)/k)+1; local t={} for i=a,min(N,b) do t[#t+1]=p[i] end
    if #t>1 then A.nastro(t,function(u) local v=((a-1)+u*(b-a))/(N-1); return w*min(1,0.12+v*3.2)*(1-0.25*max(0,v-0.85)/0.15) end,m,{curva=false,t=o.t,d=o.d and (o.d+j*0.01) or nil,base=0}) end end
  for i=3,N-3,o.passo or 3 do local a=p[i]; local b=p[i+1]; local X,Y=A.P(a[1],a[2],a[3]); local X2,Y2=A.P(b[1],b[2],b[3]); local dx,dy=X2-X,Y2-Y; local n=sqrt(dx*dx+dy*dy); if n>0.01 then local v=(i-1)/(N-1); local r=w*min(1,0.12+v*3.2)*K*0.55; tocca((o.d or (a[1]+a[2]+a[3]))+0.9,'\\path[draw='..(o.squame or (m..'5'))..',line width=0.8,opacity=0.8] ('..fm(X-dy/n*r)..','..fm(Y+dx/n*r)..') -- ('..fm(X+dy/n*r*0.9)..','..fm(Y-dx/n*r*0.9)..');') end end
  local e=p[N]; local q=p[N-3]; local h=A.norm{e[1]-q[1],e[2]-q[2],0}; local d=(o.d or (e[1]+e[2]+e[3]))+w*2
  if o.cappuccio then local X,Y=A.P(e[1],e[2],e[3]); local r=w*o.cappuccio; local t={} for i=0,28 do local u=i*pi/14; local wd=(cos(u)>0 and 1 or 1); t[#t+1]={X+r*1.15*sin(u)*(1-0.35*max(0,-cos(u))),Y-r*1.5*cos(u)+r*0.5} end tocca(d-1,pezzo(t,m..'2','linea',0.9)..pezzo((function() local z={} for i,v in ipairs(t) do z[i]={X+(v[1]-X)*0.72,Y+(v[2]-Y)*0.78} end return z end)(),m..'3')) end
  A.uovo(e[1]+h[1]*w*0.6,e[2]+h[2]*w*0.6,e[3],w*1.55,w*1.05,w*0.85,m,{dir=math.deg(math.atan(h[2],h[1])),t=(o.t or 0)+0.4,d=d}) end

---------------------------------------------------------------- plants, ground, buildings
-- a crown of leaves: balls with one outline around all
function A.chioma(list,m,o) o=o or {}; local s1,s2={}, {}; local d=-1e9
  for _,b in ipairs(list) do local X,Y=A.P(b[1],b[2],b[3]); local r=b[4]*K; d=max(d,b[1]+b[2]+b[3]); s1[#s1+1]='('..fm(X)..','..fm(Y)..') circle ('..fm(r+0.8)..')' end
  s2[1]='\\path[fill='..(o.line or 'linea')..'] '..table.concat(s1,' ')..';'
  table.sort(list,function(a,b) return a[1]+a[2]+a[3]<b[1]+b[2]+b[3] end)
  for _,b in ipairs(list) do s2[#s2+1]=A.palla(b[1],b[2],b[3],b[4],m,{solo=true,line=false,t=o.t}) end
  tocca(o.d or d,table.concat(s2)) end
function A.albero(x,y,z,s,o) o=o or {}; local m=o.m or 'c'; local al=o.alto or 1
  local tr=o.storto or 3; A.nastro({{x,y,z-1},{x+tr*s*0.4,y-tr*s*0.3,z+18*s*al},{x,y,z+38*s*al}},function(u) return s*(4.6-2.2*u) end,o.tronco or 'e',{t=-1.2,d=x+y+z+6*s})
  for _,r in ipairs{{-9,6,46},{10,-7,48}} do A.nastro({{x+1,y,z+26*s*al},{x+r[1]*0.6*s,y+r[2]*0.6*s,z+(r[3]-10)*s*al},{x+r[1]*s,y+r[2]*s,z+r[3]*s*al}},function(u) return s*(2.2-1.1*u) end,o.tronco or 'e',{t=-1.2,d=x+y+z+7*s}) end
  local h=38*s*al; A.chioma({{x-13*s,y+4*s,z+h+6*s,11*s},{x+13*s,y-5*s,z+h+7*s,11.5*s},{x-4*s,y-10*s,z+h+14*s,11*s},{x+3*s,y+10*s,z+h+8*s,11.5*s},{x,y,z+h+19*s,12.5*s},{x+9*s,y+7*s,z+h+14*s,8*s}},m,{t=o.t or -0.9,d=x+y+z+h+4*s}) end
function A.cedro(x,y,z,s,o) o=o or {}; A.tornio(x,y,z,{{2.2*s,0},{1.8*s,10*s}},'e',{t=-1}); local pr={} for k=0,3 do local r=(15-k*3.1)*s; local b=(8+k*11)*s; A.tornio(x,y,z,{{r,b},{r*0.9,b+1.4*s},{r*0.28,b+15*s}, k==3 and {0,b+19*s} or {r*0.27,b+15.5*s}},o.m or 'c',{t=o.t or -0.8,d=x+y+z+b+6*s}) end end
function A.palma(x,y,z,s,o) o=o or {}; local top={x+5*s,y-4*s,z+50*s}; A.nastro({{x,y,z},{x+1*s,y,z+26*s},top},function(u) return s*(3.2-1.2*u) end,'e',{t=-0.8,d=x+y+z+8*s})
  for i=0,8 do local a=i*40*pi/180+0.3; local r=25*s; A.foglia(top,{top[1]+r*cos(a),top[2]+r*sin(a),top[3]-7*s+4*s*sin(i*2)},4.2*s,(o.m or 'c')..(2+i%3),{piega=(cos(a)-sin(a))*-5*s,nervo=(o.m or 'c')..'5',d=top[1]+top[2]+top[3]+(cos(a)+sin(a))*6*s}) end end
function A.cespo(x,y,z,s,tone) for k=-2,2 do local X,Y=A.P(x,y,z); tocca(x+y+z+1,'\\path[draw='..(tone or 'linea')..',line width=0.9,line cap=round] ('..fm(X+k*2*s)..','..fm(Y)..') -- ('..fm(X+k*3.6*s)..','..fm(Y-(7-abs(k)*1.4)*s)..');') end end
function A.sasso(x,y,z,r,o) o=o or {}; A.uovo(x,y,z+r*0.35,r,r*0.8,r*0.62,o.m or 'p',{dir=o.dir or 20,t=o.t or -0.3}) end
-- floating ground: an irregular disc with its rock underneath. o.fondo depth, o.m top material
function A.isola(rx,ry,o) o=o or {}; local cx,cy,z=o.x or 0,o.y or 0,o.z or 0; local n=o.n or 40; local sd=o.seme or 1; local ro=o.ruvido or 0.05; local qu=o.quadro or 2.6
  local function R(a) local c,s=abs(cos(a)),abs(sin(a)); local sup=(c^qu+s^qu)^(-1/qu); return sup*(1+ro*sin(3*a+sd)+ro*0.7*sin(7*a+sd*2.3)+ro*0.4*sin(13*a+sd*5)) end
  local function pt(a,k,h) local r=R(a)*k; return {cx+rx*r*cos(a),cy+ry*r*sin(a),z+h} end
  local top={} for i=0,n*2-1 do top[#top+1]=pt(i*pi/n,1,0) end
  local D=o.fondo or 90; local lv={{1,0},{0.985,-0.10*D},{0.86,-0.34*D},{0.56,-0.70*D},{0.20,-1.0*D}}; local m=o.roccia or 'p'
  local s={} local function jj(i,k) return 1+0.10*sin(i*2.1+k*1.7+sd)+0.06*sin(i*5.3+k) end
  for k=#lv-1,1,-1 do local st=k==1 and 2 or 3; for i=-n,n*2,st do local a0,a1=(i)*pi/n,(i+st)*pi/n; local am=(a0+a1)/2; if am>-pi/4-0.05 and am<3*pi/4+0.05 then
      local function q(i2,kk) local L0=lv[kk]; local u=i2*pi/n; local f=kk>2 and jj(i2,kk) or 1; return pt(u,L0[1]*(kk>2 and (2-f) or 1),L0[2]*f) end
      local nn=A.norm{cos(am),sin(am),k>1 and -0.25 or 0}; local tone=m..max(1,min(4,(k==1 and 3 or 4-k)+((cos(am)>sin(am)) and 1 or 0)+(((i*7+k*3)%5==0) and 1 or 0))); s[#s+1]=pezzo({q(i,k),q(i+st,k),q(i+st,k+1),q(i,k+1)},tone,k==1 and 'linea' or 'linea',k==1 and 0.6 or 0.4) end end end
  s[#s+1]=pezzo(top,o.tinta or 'p3','linea',1.1); tocca(o.d or -1e6,table.concat(s)); A.dentro=function(x,y) local a=math.atan((y-cy)/ry,(x-cx)/rx); local r=R(a); return ((x-cx)/rx)^2+((y-cy)/ry)^2<(r*0.86)^2 end; A.orlo=function(x,y) local a=math.atan((y-cy)/ry,(x-cx)/rx); local r=R(a); return ((x-cx)/rx)^2+((y-cy)/ry)^2<r^2 end end
-- grass and pebbles scattered on the ground; o.no={{x,y,r},...} places to leave free
function A.prato(rx,ry,n,o) o=o or {}; local g={linea={},c4={}}; for i=1,n do local x,y=(o.x or 0)-rx+((i*73.7+(o.seme or 0)*31)%(2*rx)),(o.y or 0)-ry+((i*127.3+(o.seme or 0)*17)%(2*ry)); local ok=not A.dentro or A.dentro(x,y); for _,c in ipairs(o.no or {}) do if (x-c[1])^2+(y-c[2])^2<c[3]^2 then ok=false end end
    if ok then if i%7==0 then A.sasso(x,y,o.z or 0,2.6+(i%3)) else local X,Y=A.P(x,y,o.z or 0); local s=0.8+0.2*(i%3); local t=g[i%3==0 and 'c4' or 'linea']; for k=-1,1 do t[#t+1]=string.format('(%.1f,%.1f) -- (%.1f,%.1f)',X+k*2.4*s,Y,X+k*4.4*s,Y-(7-abs(k)*1.6)*s) end end end end
  for _,c in ipairs{'linea','c4'} do local t=g[c]; if #t>0 then tocca(-7e5,'\\path[draw='..c..',line width=0.9,line cap=round,opacity=0.8] '..table.concat(t,' ')..';') end end end
-- water inside an outline of points of the ground
function A.acqua(pts,o) o=o or {}; local z=o.z or 0.2; local p={} for i,q in ipairs(pts) do p[i]={q[1],q[2],z} end if o.curva~=false then p[#p+1]=p[1]; p=liscia(p,8) end
  tocca(o.d or -9e5,pezzo(p,o.tinta or 'c2','c4',1)) end
function A.onde(x,y,w,n,o) o=o or {}; for i=1,n do local a,b=x+((i*61)%(2*w))-w,y+((i*97)%(2*w))-w; if not o.keep or o.keep(a,b) then local X,Y=A.P(a,b,o.z or 0.3); tocca(o.d or -8e5,'\\path[draw=c5,line width=0.9,line cap=round,opacity=0.8] ('..fm(X-7)..','..fm(Y)..') .. controls ('..fm(X-3)..','..fm(Y-3)..') and ('..fm(X+3)..','..fm(Y+3)..') .. ('..fm(X+7)..','..fm(Y)..');') end end end
function A.monte(x,y,z,r,h,o) o=o or {}; local n=o.n or 9; local sd=o.seme or 1; local m=o.m or 'p'; local s={}; local cima={x+r*0.05*sin(sd),y+r*0.05*cos(sd),z+h}
  local function b(i,k) local a=(i+(k==1 and 0.5 or 0))*2*pi/n; local rr=(k==0 and 1 or 0.48)*r*(1+0.14*sin(i*2.7+sd*3+k)); return {x+rr*cos(a),y+rr*sin(a),z+(k==0 and 0 or h*(0.52+0.10*sin(i*1.9+sd)))} end
  local fc={} local function face(p,q,t,snow) local u={q[1]-p[1],q[2]-p[2],q[3]-p[3]}; local v={t[1]-p[1],t[2]-p[2],t[3]-p[3]}; local nn=A.norm(cross(u,v)); if nn[3]<0 then nn={-nn[1],-nn[2],-nn[3]} end local vis=dot(nn,V)>0; fc[#fc+1]={(p[1]+p[2]+q[1]+q[2]+t[1]+t[2])/3-(vis and 0 or 4*r),pezzo({p,q,t},vis and A.shade(snow and 'c' or m,nn,snow and 2 or (o.t or 0)) or m..'1','linea',0.6)} end
  for i=0,n-1 do local a,b1,c,d=b(i,0),b(i+1,0),b(i,1),b(i+1,1); face(a,b1,c); face(b1,d,c); if o.neve then local f=0.45; local function mid(p) return {cima[1]+(p[1]-cima[1])*f,cima[2]+(p[2]-cima[2])*f,cima[3]+(p[3]-cima[3])*f} end local e,g=mid(c),mid(d); face(c,d,e); face(d,g,e); face(e,g,cima,true) else face(c,d,cima) end end
  table.sort(fc,function(p,q) return p[1]<q[1] end); for _,f in ipairs(fc) do s[#s+1]=f[2] end tocca(o.d or (x+y+z),table.concat(s)) end
-- a round hut of straw; o.porta the side of the door in degrees (45 faces the reader)
function A.capanna(x,y,z,s,o) o=o or {}; A.tornio(x,y,z,{{17*s,0},{17*s,20*s}},'p',{t=0.4,d=x+y+z+4*s}); local a=(o.porta or 60)*pi/180; local t={} for i=0,10 do local u=a+(-0.34+0.68*i/10); t[#t+1]={x+17.1*s*cos(u),y+17.1*s*sin(u),z+(13+3*sin(pi*i/10))*s} end local u0,u1=a+0.34,a-0.34; t[#t+1]={x+17.1*s*cos(u0),y+17.1*s*sin(u0),z}; t[#t+1]={x+17.1*s*cos(u1),y+17.1*s*sin(u1),z}; tocca(x+y+z+5*s,pezzo(t,o.luce and 'e4' or 'p1','linea',0.8))
  A.tornio(x,y,z,{{24*s,15*s},{17*s,24*s},{9*s,34*s},{2*s,42*s},{0,45*s}},'e',{t=-0.6,d=x+y+z+12*s}); for i=0,14 do local u=(-50+i*13.5)*pi/180; tocca(x+y+z+12.1*s,'\\path[draw=linea,line width=0.5,opacity=0.7] '..A.tikzpath{{x+24*s*cos(u),y+24*s*sin(u),z+15*s},{x+17*s*cos(u),y+17*s*sin(u),z+24*s},{x+9*s*cos(u),y+9*s*sin(u),z+34*s},{x+2*s*cos(u),y+2*s*sin(u),z+42*s}}..';') end end
-- a temple pavilion: steps, four columns, a tiered roof
function A.tempio(x,y,z,s,o) o=o or {}; local m=o.m or 'p'; for k=0,2 do local r=(40-6*k)*s; A.box(x-r,y-r,z+k*4*s,2*r,2*r,4*s,m,{dz=-60*s+k}) end
  local zz=z+12*s; for _,c in ipairs{{-20,-20},{20,-20},{-20,20},{20,20}} do A.tornio(x+c[1]*s,y+c[2]*s,zz,{{4.4*s,0},{4.4*s,3*s},{2.8*s,5*s},{2.6*s,32*s},{4.6*s,36*s},{4.6*s,39*s}},o.colonne or 'e',{t=0.3,orli={1,2,6},d=x+y+c[1]*s+c[2]*s+zz+(c[1]+c[2]>0 and 46*s or 0)}) end
  local zt=zz+39*s; for k=0,3 do local r=(29-7*k)*s; A.box(x-r,y-r,zt+k*9*s,2*r,2*r,3*s,m,{dz=50*s+k*6}); local q=r-3.5*s; A.box(x-q,y-q,zt+(k*9+3)*s,2*q,2*q,6*s,m,{dz=50*s+k*6+2}) end A.tornio(x,y,zt+36*s,{{4*s,0},{5*s,4*s},{1.5*s,10*s},{2.4*s,13*s},{0,19*s}},'e',{t=1.4,d=x+y+zt+120*s}) end
-- a wall with an arched door, seen on the face x=const ('x') or y=const ('y')
function A.fuoco(x,y,z,s) A.prism(x,y,z,10*s,4*s,4,'e',{rot=45,w=0.7,t=-1}); local X,Y=A.P(x,y,z+4*s); tocca(x+y+z+10*s,''); faccia=nil
  local function t(k,dx) local q=11*s*k; return string.format('(%.2f,%.2f) .. controls (%.2f,%.2f) and (%.2f,%.2f) .. (%.2f,%.2f) .. controls (%.2f,%.2f) and (%.2f,%.2f) .. cycle',X,Y,X-q*0.62,Y-q*0.05,X-q*0.42,Y-q*0.62,X+dx*q,Y-q*1.5,X+q*0.10,Y-q*0.95,X+q*0.72,Y-q*0.25) end
  tocca(x+y+z+12*s,'\\path[fill=e3,draw=accento,line width=0.9] '..t(1,0.10)..';\\path[fill=e5] '..t(0.66,0.06)..';\\path[fill=chiaro] '..t(0.33,0.02)..';') end
function A.vaso(x,y,z,s,o) o=o or {}; A.tornio(x,y,z,{{3.5*s,0},{7.5*s,5*s},{8*s,9*s},{5*s,14*s},{3.6*s,16*s},{5*s,18*s}},o.m or 'e',{t=o.t or 0.3,orli={1,6}}); local g={} for w=0,354,12 do local u=w*pi/180; g[#g+1]={x+5*s*cos(u),y+5*s*sin(u),z+18*s} end tocca(x+y+z+12*s,pezzo(g,o.pieno or 'p1','linea',0.7)) end
function A.loto(x,y,z,s,o) o=o or {}; local m=o.m or 'e'; for k=0,1 do local n=8; for i=0,n-1 do local a=(i+k*0.5)*2*pi/n; local r=(k==0 and 17 or 10)*s; local up=(k==0 and 5 or 12)*s; local d=x+y+z+(cos(a)+sin(a))*6*s+k*3*s; A.foglia({x,y,z+1*s},{x+r*cos(a),y+r*sin(a),z+up},4.6*s,m..((cos(a)+sin(a)>0) and (4-k) or (3-k)+1),{d=d}) end end end
-- a throne or seat
function A.trono(x,y,z,s,dir) local h=verso(dir); A.box(x-15*s,y-15*s,z,30*s,30*s,12*s,'e',{dz=-22*s}); local b=5*s; if h[1]==1 then A.box(x-19*s,y-15*s,z,b,30*s,46*s,'e',{dz=-60*s}) elseif h[2]==1 then A.box(x-15*s,y-19*s,z,30*s,b,46*s,'e',{dz=-60*s}) end end

---------------------------------------------------------------- sky, on the page (X to the right, Y down)
function A.stelle(list,W,H) local function r(i,k) local v=sin(i*12.9898+k*78.233)*43758.5453; return v-floor(v) end
  if type(list)=='number' then local n=list; local seme=W and 0 or 0; list={} for i=1,n do list[i]={r(i,1)*(W or 640),r(i,2)*(H or 300),r(i,3)<0.25 and 1 or 0} end end
  local p={} for i,s in ipairs(list) do if s[3]==1 then local q=s[4] or 5; A.raw(string.format('\\path[fill=stella] (%.1f,%.1f) .. controls (%.1f,%.1f) .. (%.1f,%.1f) .. controls (%.1f,%.1f) .. (%.1f,%.1f) .. controls (%.1f,%.1f) .. (%.1f,%.1f) .. controls (%.1f,%.1f) .. cycle;',s[1],s[2]-q,s[1]+q*0.15,s[2]-q*0.15,s[1]+q,s[2],s[1]+q*0.15,s[2]+q*0.15,s[1],s[2]+q,s[1]-q*0.15,s[2]+q*0.15,s[1]-q,s[2],s[1]-q*0.15,s[2]-q*0.15)) else p[#p+1]=string.format('(%.1f,%.1f) circle (%.1f)',s[1],s[2],0.7+0.8*r(i,4)) end end
  if #p>0 then A.raw('\\path[fill=ciano,opacity=0.7] '..table.concat(p,' ')..';') end end
function A.luna(X,Y,r,o) o=o or {}; for k=3,1,-1 do A.raw(string.format('\\path[draw=ciano,line width=0.7,opacity=%.2f] (%.1f,%.1f) circle (%.1f);',0.42-0.10*k,X,Y,r*(1+0.28*k))) end
  A.raw(string.format('\\path[fill=c5,draw=ciano,line width=0.9] (%.1f,%.1f) circle (%.1f);',X,Y,r)); if (o.fase or 1)<1 then local t={} for i=0,24 do local u=-pi/2+pi*i/24; t[#t+1]={X-r*cos(u),Y+r*sin(u)} end for i=24,0,-1 do local u=-pi/2+pi*i/24; t[#t+1]={X+(1-2*(o.fase))*r*cos(u)*-1*-1,Y+r*sin(u)} end A.raw(pezzo(t,'c1')) else for _,c in ipairs{{-0.3,-0.25,0.22},{0.32,0.1,0.16},{-0.1,0.42,0.13},{0.15,-0.5,0.1}} do A.raw(string.format('\\path[fill=c4] (%.1f,%.1f) circle (%.1f);',X+c[1]*r,Y+c[2]*r,c[3]*r)) end end end
function A.sole(X,Y,r,o) o=o or {}; for i=0,23 do local a=i*pi/12; local l=(i%2==0) and 1.75 or 1.42; A.raw(string.format('\\path[draw=accento,line width=1.2,line cap=round,opacity=0.8] (%.1f,%.1f) -- (%.1f,%.1f);',X+r*1.2*cos(a),Y+r*1.2*sin(a),X+r*l*cos(a),Y+r*l*sin(a))) end A.raw(string.format('\\path[fill=e5,draw=accento,line width=1] (%.1f,%.1f) circle (%.1f); \\path[fill=chiaro,opacity=0.35] (%.1f,%.1f) circle (%.1f);',X,Y,r,X+r*0.15,Y-r*0.2,r*0.6)) end
function A.nuvola(X,Y,s,o) o=o or {}; local c={{-34,0,13},{-17,-9,17},{4,-14,21},{24,-6,16},{39,1,11}}; local t=o.tinta or 'c2'; local a={} for _,q in ipairs(c) do a[#a+1]=string.format('(%.1f,%.1f) circle (%.1f)',X+q[1]*s,Y+q[2]*s,(q[3])*s) end local base=string.format('(%.1f,%.1f) -- (%.1f,%.1f)',X-34*s,Y+6.5*s,X+39*s,Y+6.5*s); local op=o.op and ',opacity='..o.op or ''
  local u=table.concat(a,' '); A[o.ordina and 'item' or 'raw'](o.ordina and o.d or '\\path[fill='..t..',draw='..(o.line or 'c4')..',line width=1.8'..op..'] '..u..';\\path[draw='..(o.line or 'c4')..',line width='..fm(13*s+1.8)..',line cap=round'..op..'] '..base..';\\path[fill='..t..op..'] '..u..';\\path[draw='..t..',line width='..fm(13*s)..',line cap=round'..op..'] '..base..';\\path[draw='..(o.line or 'c4')..',line width=0.9,opacity=0.7] '..string.format('(%.1f,%.1f) .. controls (%.1f,%.1f) and (%.1f,%.1f) .. (%.1f,%.1f);',X-20*s,Y-2*s,X-16*s,Y-14*s,X+2*s,Y-14*s,X+4*s,Y-2*s),'') end
function A.pioggia(X0,X1,Y0,Y1,n,o) o=o or {}; local p={} for i=1,n do local a=X0+((i*67.3)%(X1-X0)); local b=Y0+((i*41.9)%(Y1-Y0)); local l=9+(i%4)*3; p[#p+1]=string.format('(%.1f,%.1f) -- (%.1f,%.1f)',a,b,a-l*0.28,b+l) end A.raw('\\path[draw=c5,line width=1,line cap=round,opacity=0.75] '..table.concat(p,' ')..';') end
-- a great pale disc behind the scene
function A.disco(X,Y,r,o) o=o or {}; A.raw(string.format('\\path[fill=%s,opacity=%.2f] (%.1f,%.1f) circle (%.1f);',o.tinta or 'c2',o.op or 0.35,X,Y,r)); A.raw(string.format('\\path[draw=%s,line width=0.8,opacity=0.5] (%.1f,%.1f) circle (%.1f);',o.line or 'ciano',X,Y,r)) end
---------------------------------------------------------------- things
function A.ruota(x,y,z,r,dir,o) o=o or {}; local h=verso(dir); local s={}; local function c(q,k) local t={} for i=0,35 do local u=i*pi/18; t[#t+1]={x+h[1]*q*cos(u)+(k or 0)*abs(h[2]),y+h[2]*q*cos(u)+(k or 0)*abs(h[1]),z+r+q*sin(u)} end return t end
  s[1]=pezzo(c(r,-3),'e1','linea',0.7); s[2]=pezzo(c(r),'e3','linea',0.9); s[3]=pezzo(c(r*0.78),o.fondo or 'p1','linea',0.7); for i=0,3 do local u=i*pi/4+(o.gira or 0.2); s[#s+1]='\\path[draw=e4,line width=1.8] '..A.tikzpath{{x+h[1]*r*0.8*cos(u),y+h[2]*r*0.8*cos(u),z+r+r*0.8*sin(u)},{x-h[1]*r*0.8*cos(u),y-h[2]*r*0.8*cos(u),z+r-r*0.8*sin(u)}}..';' end s[#s+1]=pezzo(c(r*0.2),'e5','linea',0.7); tocca(o.d or (x+y+z+r),table.concat(s)) end
-- a chariot that runs towards dir; its horses are separate
function A.carro(x,y,z,s,dir,o) o=o or {}; local h=verso(dir); local lx,ly=abs(h[2]),abs(h[1]); A.ruota(x-lx*17*s,y-ly*17*s,z,13*s,dir,{d=x+y+z-40*s}); local w,d=(abs(h[1])*30+lx*26)*s,(abs(h[2])*30+ly*26)*s; A.box(x-w/2,y-d/2,z+10*s,w,d,5*s,'e',{dz=-10*s}); A.box(x-w/2+(h[1]>0 and w-4*s or 0),y-d/2+(h[2]>0 and d-4*s or 0),z+15*s,(h[1]~=0) and 4*s or w,(h[2]~=0) and 4*s or d,15*s,'e',{dz=(h[1]+h[2]>0) and 20*s or -30*s}); A.ruota(x+lx*17*s,y+ly*17*s,z,13*s,dir,{d=x+y+z+30*s}); A.nastro({{x+h[1]*14*s,y+h[2]*14*s,z+12*s},{x+h[1]*34*s,y+h[2]*34*s,z+14*s},{x+h[1]*52*s,y+h[2]*52*s,z+22*s}},1.5*s,'e',{t=0.5,d=x+y+z+8*s}) end
-- the thunderbolt, from one point of space to another
function A.folgore(p,q,s,d) A.nastro({p,{(p[1]+q[1])/2,(p[2]+q[2])/2,(p[3]+q[3])/2},q},function(u) return s*(0.9+2.6*abs(abs(u-0.5)-0.3)) end,'e',{t=2.2,d=d,curva=false}) end
function A.lampo(X,Y,s) A.raw(string.format('\\path[fill=stella,draw=accento,line width=0.8,line join=round] (%.1f,%.1f) -- (%.1f,%.1f) -- (%.1f,%.1f) -- (%.1f,%.1f) -- (%.1f,%.1f) -- (%.1f,%.1f) -- cycle;',X,Y,X+14*s,Y,X+5*s,Y+22*s,X+15*s,Y+22*s,X-10*s,Y+62*s,X-1*s,Y+30*s)) end
-- a bow held upright at p, drawn towards direction dir
function A.arco(p,s,dir,d) local h=verso(dir); local function q(f,u) return {p[1]+h[1]*f*s,p[2]+h[2]*f*s,p[3]+u*s} end A.nastro({q(-6,24),q(2,18),q(3,0),q(2,-18),q(-6,-24)},1.2*s,'e',{t=1,d=d}); local a={A.P(table.unpack(q(-6,24)))}; local b={A.P(table.unpack(q(-6,-24)))}; A.item(d or p[1]+p[2]+p[3],string.format('\\path[draw=grigio,line width=0.8] (%.1f,%.1f) -- (%.1f,%.1f);',a[1],a[2],b[1],b[2])) end
function A.spada(p,q,s,d) A.foglia(p,q,2.2*s,'c5',{line='chiaro',d=d,nervo='c3'}); A.palla(p[1],p[2],p[3],2.2*s,'e',{t=1,d=(d or 0)+0.1}) end
-- a boat that looks along dir; people can stand on it at height z+9*s
function A.barca(x,y,z,s,dir,o) o=o or {}; local h=verso(dir); local function q(f,l,u) return {x+(f*h[1]+l*abs(h[2]))*s,y+(f*h[2]+l*abs(h[1]))*s,z+u*s} end local m=o.m or 'e'
  local A1,B1,C1={}, {}, {} for i=0,24 do local t=-1+i/12; local w=17*(1-abs(t)^2.6)^0.7; local r=9+15*abs(t)^3; A1[#A1+1]=q(t*52,-w,r); B1[#B1+1]=q(t*52,w,r); C1[#C1+1]=q(t*46,w*0.55,r*0.55-5) end
  local a={} for _,p in ipairs(A1) do a[#a+1]=p end for i=#B1,1,-1 do a[#a+1]=B1[i] end local b={} for _,p in ipairs(B1) do b[#b+1]=p end for i=#C1,1,-1 do b[#b+1]=C1[i] end
  tocca(o.d or x+y+z-30*s,pezzo(a,m..'2','accento',1)); tocca((o.d or x+y+z)+(o.d and 0.5 or 26*s),pezzo(b,m..'4','accento',1)..'\\path[draw='..m..'2,line width=0.8] '..A.tikzpath((function() local t={} for i=1,#B1 do t[i]={(B1[i][1]+C1[i][1])/2,(B1[i][2]+C1[i][2])/2,(B1[i][3]+C1[i][3])/2} end return t end)())..';') end
-- an arched gate: two pillars and a beam, seen from the side dir
function A.porta(x,y,z,s,dir,o) o=o or {}; local h=verso(dir); local lx,ly=abs(h[2]),abs(h[1]); local m=o.m or 'p'; for _,k in ipairs{-1,1} do A.box(x+lx*k*22*s-5*s,y+ly*k*22*s-5*s,z,10*s,10*s,52*s,m,{dz=k*6*s-20*s}) end A.box(x-(lx*30+ly*6)*s,y-(ly*30+lx*6)*s,z+52*s,(lx*60+ly*12)*s,(ly*60+lx*12)*s,7*s,m,{dz=20*s}); A.box(x-(lx*24+ly*5)*s,y-(ly*24+lx*5)*s,z+59*s,(lx*48+ly*10)*s,(ly*48+lx*10)*s,6*s,'e',{dz=24*s}) end
-- a hall open towards the reader: a tiled floor and a row of columns on the two far sides
function A.sala(r,o) o=o or {}; local z=o.z or 0; A.box(-r,-r,z-12,2*r,2*r,12,'p',{dz=-9e5}); for i=1,o.n or 7 do local t=-r+2*r*i/((o.n or 7)+1); A.item(-8.9e5,'\\path[draw=linea,line width=0.5,opacity=0.6] '..A.tikzpath{{t,-r,z},{t,r,z}}..' '..A.tikzpath{{-r,t,z},{r,t,z}}..';') end
  local c=o.colonne or 4; for i=0,c-1 do local t=-r+14+(2*r-28)*i/(c-1); for _,p in ipairs{{t,-r+14},{-r+14,t}} do if not (i==0 and p[2]==t) then A.tornio(p[1],p[2],z,{{9,0},{9,5},{6,8},{5.4,o.alto or 92},{9,(o.alto or 92)+6},{9,(o.alto or 92)+11}},'e',{t=-0.4,orli={1,2,6},d=p[1]+p[2]-200+i}) end end end
  if o.trave~=false then local h=(o.alto or 92)+11+z; A.box(-r,-r,h,2*r,22,9,'p',{dz=-3*r}); A.box(-r,-r,h,22,2*r,9,'p',{dz=-3*r+1}) end end
-- a cloud to stand on, in space
function A.nube(x,y,z,s,o) o=o or {}; local l={} for i=0,8 do local a=i*2*pi/9; l[#l+1]={x+30*s*cos(a),y+30*s*sin(a),z-9*s+2*s*sin(i*2.3),(12+2*sin(i*1.7))*s} end l[#l+1]={x,y,z-7*s,22*s}; A.chioma(l,o.m or 'c',{t=o.t or 0.2,line='c4',d=o.d or x+y+z-20*s}) end
---------------------------------------------------------------- other animals
function A.leone(o) local at,add,uovo,nastro,fine,s=corpo(o); local m=o.m or 'e'; local t=o.t or 0.2
  zampe(nastro,m,t-0.9,{{-14,-5,-1,1},{13,-5,2,3}},15,3); uovo(0,0,20,18,7.4,8,m,{t=t}); nastro({{-17,0,24},{-26,1,22},{-30,2,32}},function(u) return 1.5 end,m,{t=t}); uovo(-31,2,34,3,2.4,3,m,{t=t-2}); zampe(nastro,m,t,{{-13,5,-1,1},{14,5,2,3}},15,3.3)
  for i=0,8 do local a=i*2*pi/9; uovo(17,8*cos(a),29+9*sin(a),5,4.6,4.6,m,{t=t-1.6,line='linea',w=0.5}) end uovo(21,0,30,7,6.6,6.6,m,{t=t+0.5}); uovo(27,0,27.5,4,3.4,3,m,{t=t+1}); fine(); return at end
function A.cervo(o) local at,add,uovo,nastro,fine,s=corpo(o); local m=o.m or 'e'; local t=o.t or 0.5
  zampe(nastro,m,t-0.9,{{-11,-3,-1,0},{10,-3,2,o.corsa and 10 or 0}},19,1.5); uovo(0,0,23,14,5.4,6,m,{t=t}); zampe(nastro,m,t,{{-11,3,-1,o.corsa and -8 or 0},{10.5,3,1,0}},19,1.6); nastro({{10,0,26},{14,0,35},{17,0,40}},function(u) return 3.8-1.6*u end,m,{t=t}); uovo(20,0,41,5.4,2.7,2.9,m,{t=t,su=-20})
  for _,l in ipairs{-1,1} do nastro({{16,l*1.5,44},{13,l*6,51},{15,l*9,59}},0.9,'p',{t=2}); nastro({{13.4,l*5.4,50},{18,l*7,54}},0.8,'p',{t=2}) end add(A.foglia(at(16,2,43),at(12,5,45),1.6*s,m..'3',{solo=true})); fine(); return at end
function A.pesce(o) local at,add,uovo,nastro,fine,s=corpo(o); local m=o.m or 'c'; local t=o.t or 0.6; add(A.foglia(at(-16,0,0),at(-32,0,13),5*s,m..'3',{solo=true})); add(A.foglia(at(-16,0,0),at(-32,0,-10),5*s,m..'4',{solo=true})); uovo(0,0,0,20,7.5,10,m,{t=t}); add(A.foglia(at(4,0,9),at(-10,0,19),5*s,m..'4',{solo=true,nervo=m..'5'})); add(A.foglia(at(4,7,-1),at(-8,11,-5),3.4*s,m..'5',{solo=true})); uovo(14,5,2.5,1.8,1.4,1.8,'p',{t=3}); if o.corno then nastro({{15,0,8},{22,0,20},{28,0,26}},function(u) return 2.4-2*u end,'e',{t=1.5}) end fine(); return at end
function A.tartaruga(o) local at,add,uovo,nastro,fine,s=corpo(o); local m=o.m or 'c'; nastro({{-11,-9,4},{-16,-15,1}},3,m,{t=-0.4,curva=false}); nastro({{11,-9,4},{16,-15,1}},3,m,{t=-0.4,curva=false}); uovo(0,0,6,20,16,5,m,{t=-0.6}); uovo(0,0,8,18,14.5,11,o.guscio or 'e',{t=-0.2}); nastro({{-11,10,4},{-16,16,1}},3.2,m,{t=0.2,curva=false}); nastro({{11,10,4},{17,16,1}},3.2,m,{t=0.2,curva=false}); nastro({{16,0,7},{23,0,11}},3.4,m,{t=0.3,curva=false}); uovo(26,0,12.5,4.6,3.8,3.8,m,{t=0.4}); fine(); return at end
-- a monkey, or a bear with o.orso: upright, with a tail
function A.scimmia(o) local at,add,uovo,nastro,fine,s=corpo(o); local m=o.m or 'e'; local t=o.t or -0.4; nastro({{-5,0,10},{-14,1,8},{-16,2,22},{-10,2,30}},1.5,m,{t=t}); nastro({{0,-4,15},{2,-5,7},{3,-5,1.5}},2.4,m,{t=t-0.6}); uovo(0,0,20,7,6.6,10,m,{t=t}); nastro({{0,4,15},{2,5,7},{3,5,1.5}},2.6,m,{t=t}); local sx,dx=o.sx or {9,-6,16},o.dx or {9,7,16}; nastro({{0,-6,27},{(sx[1])/2+1,sx[2]-2,(27+sx[3])/2-2},sx},2,m,{t=t-0.5}); uovo(1.5,0,35.5,6,5.8,5.8,m,{t=t}); uovo(5,0,34.2,3.6,4,3.8,'p',{t=1.4}); nastro({{0,6,27},{(dx[1])/2+1,dx[2]+2,(27+dx[3])/2-2},dx},2.1,m,{t=t}); if o.corona then local p=at(0.5,0,40); add(A.tornio(p[1],p[2],p[3],{{4.4*s,0},{4.8*s,2*s},{2*s,6*s},{0,10*s}},'e',{solo=true,t=1.6,orli={1,2}})) end fine(); return at end
---------------------------------------------------------------- second part: crowds, postures, more animals, objects
-- a small person for crowds and for the distance: three shapes only
function A.figurina(x,y,z,s,o) o=o or {}; local m=o.veste or 'c'; local t=o.t or 3; local X,Y=A.P(x,y,z); local k=s*K; local f=string.format
  local g={f('\\path[fill=%s%d,draw=linea,line width=0.6] (%.1f,%.1f) .. controls (%.1f,%.1f) and (%.1f,%.1f) .. (%.1f,%.1f) .. controls (%.1f,%.1f) and (%.1f,%.1f) .. (%.1f,%.1f) .. controls (%.1f,%.1f) and (%.1f,%.1f) .. (%.1f,%.1f);',m,t,X-11*k,Y,X-7*k,Y-20*k,X-10*k,Y-38*k,X,Y-44*s,X+10*k,Y-38*k,X+7*k,Y-20*k,X+11*k,Y,X+7*k,Y+6*k,X-7*k,Y+6*k,X-11*k,Y)}
  g[2]=f('\\path[fill=%s%d] (%.1f,%.1f) .. controls (%.1f,%.1f) and (%.1f,%.1f) .. (%.1f,%.1f) .. controls (%.1f,%.1f) and (%.1f,%.1f) .. (%.1f,%.1f);',m,math.min(5,t+1),X+1*k,Y+2*k,X+2*k,Y-16*k,X+1*k,Y-32*k,X+2*k,Y-39*s,X+8*k,Y-34*k,X+5*k,Y-18*k,X+9*k,Y)
  g[3]=f('\\path[fill=p4,draw=linea,line width=0.6] (%.1f,%.1f) circle (%.1f);',X,Y-52*s,6*k)
  local c=o.capo or 'capelli'; if c=='capelli' then g[4]=f('\\path[fill=%s,draw=linea,line width=0.5] (%.1f,%.1f) arc[start angle=185,end angle=355,radius=%.1f] .. controls (%.1f,%.1f) and (%.1f,%.1f) .. cycle;',o.chioma or 'e1',X-6.3*k,Y-53*s,6.3*k,X+3*k,Y-56*s,X-3*k,Y-56*s)
  elseif c=='corona' then g[4]=f('\\path[fill=e5,draw=linea,line width=0.5] (%.1f,%.1f) -- (%.1f,%.1f) -- (%.1f,%.1f) -- (%.1f,%.1f) -- cycle;',X-6*k,Y-55*s,X-3*k,Y-63*s,X+3*k,Y-63*s,X+6*k,Y-55*s)
  elseif c=='velo' then g[4]=f('\\path[fill=%s,draw=linea,line width=0.5] (%.1f,%.1f) .. controls (%.1f,%.1f) and (%.1f,%.1f) .. (%.1f,%.1f) .. controls (%.1f,%.1f) and (%.1f,%.1f) .. cycle;',o.chioma or 'e3',X-9*k,Y-38*s,X-10*k,Y-66*s,X+10*k,Y-66*s,X+9*k,Y-38*s,X+4*k,Y-56*s,X-4*k,Y-56*s) end
  tocca(o.d or x+y+z+20*s,table.concat(g)) end
-- a person who lies down (o.prono: face down, bowing with the arms stretched); dir: where the head points
function A.giacente(o) local x,y,z,s=o.x,o.y,o.z or 0,o.s or 1; local h=verso(o.dir); local m=o.veste or 'p'; local t=o.t or 0; local pel=o.pelle or 'p'; local l=(h[1]-h[2]); local function q(f,l2,u) return {x+s*(f*h[1]-l2*h[2]),y+s*(f*h[2]+l2*h[1]),z+s*u} end; local g={}
  local function add(c) g[#g+1]=c end local lato=(-h[2]+h[1])>0 and 1 or -1
  add(A.nastro({q(-32,0,4),q(-14,0,5.5),q(4,0,7),q(15,0,7)},function(u) return s*(4.4+3.4*sin(pi*min(1,u*1.05))) end,m,{solo=true,t=t}))
  add(A.nastro({q(-34,3,2.5),q(-38,3.5,4)},s*1.7,pel,{solo=true,t=1,curva=false}))
  if o.prono then add(A.nastro({q(14,-6,4),q(26,-5,2.5),q(34,-3,2)},1.9*s,pel,{solo=true,t=1.2})) else add(A.nastro({q(12,lato*6,8),q(4,lato*8,9),q(-3,lato*3,13)},2*s,pel,{solo=true,t=1.2})) end
  local c=q(23,0,7.5); add(A.palla(c[1],c[2],c[3],5.9*s,pel,{solo=true,t=1.3})); local k=q(25,0,9.2); add(A.palla(k[1],k[2],k[3],5.5*s,o.chioma or 'e',{solo=true,t=o.tc or -2}))
  if o.corona then local a=q(30,0,9); add(A.palla(a[1],a[2],a[3],3*s,'e',{solo=true,t=1.6})) end
  if o.prono then add(A.nastro({q(14,6,4),q(26,5,2.5),q(34,3,2)},1.9*s,pel,{solo=true,t=1.2})) end
  tocca(o.d or x+y+z+8*s,table.concat(g)); return q end

local function quattro(o,f) local at,add,uovo,nastro,fine,s=corpo(o); f(at,add,uovo,nastro,s); fine(); return at end
local function orecchie(at,add,s,m,f,l,u,h,w) for _,k in ipairs{-1,1} do add(A.foglia(at(f,k*l,u),at(f-1.5,k*(l+1),u+h),w*s*K,m,{solo=true})) end end
function A.asino(o) local m,t=o.m or 'p',o.t or 0.7; return quattro(o,function(at,add,uovo,nastro,s)
  zampe(nastro,m,t-0.8,{{-12,-4,1},{11,-4,1}},15,2); uovo(0,0,21,16,7,7.4,m,{t=t}); nastro({{-15,0,23},{-19,1,16},{-19,1,9}},function(u) return 1 end,m,{t=t}); uovo(-19,1,8,1.8,1.8,3,'e',{t=-1}); zampe(nastro,m,t,{{-12,4,-1},{12,4,1}},15,2.2)
  nastro({{11,0,24},{17,0,31},{20,0,35}},function(u) return 5-1.6*u end,m,{t=t}); uovo(25,0,33,7.6,3.5,3.9,m,{t=t,su=-36}); uovo(29.5,0,29.5,3,2.8,2.6,'p',{t=3}); nastro({{8,0,29},{14,0,35},{19,0,40}},function(u) return 1.6 end,'e',{t=-1}); orecchie(at,add,s,m..'4',20,2,37,13,1.9) end) end
function A.cane(o) local m,t=o.m or 'e',o.t or 0; return quattro(o,function(at,add,uovo,nastro,s)
  zampe(nastro,m,t-0.8,{{-10,-3,-1,2},{9,-3,2,4}},11,1.5); uovo(0,0,15,13,5,5.2,m,{t=t}); nastro({{-12,0,17},{-18,1,22},{-17,1,28}},function(u) return 1.5-0.8*u end,m,{t=t}); zampe(nastro,m,t,{{-10,3,-1,-2},{10,3,1,0}},11,1.7)
  nastro({{10,0,17},{14,0,(o.testa or 23)}},function(u) return 4-0.8*u end,m,{t=t,curva=false}); uovo(16,0,(o.testa or 23)+2,4.4,3.9,3.9,m,{t=t}); nastro({{18,0,(o.testa or 23)+1},{24,0,(o.testa or 23)-1}},function(u) return 2.3-0.9*u end,m,{t=t,curva=false}); orecchie(at,add,s,m..'2',14,2.6,(o.testa or 23)+4,5,1.6) end) end
function A.gatto(o) local m,t=o.m or 'e',o.t or 0.4; return quattro(o,function(at,add,uovo,nastro,s) nastro({{-7,2,3},{-14,6,2},{-13,10,6},{-9,11,10}},1.5,m,{t=t}); uovo(-2,0,7,8,6,7,m,{t=t}); uovo(2,0,13,5,4.6,6,m,{t=t}); nastro({{5,-2,9},{6.5,-2,1.3}},1.5,m,{t=t,curva=false}); nastro({{5,3,9},{6.8,3,1.3}},1.6,m,{t=t,curva=false}); orecchie(at,add,s,m..'3',3,2.9,23,5.5,1.8); uovo(4,0,21.5,5,5.2,4.4,m,{t=t+0.3}) end) end
function A.tigre(o) local m,t=o.m or 'e',o.t or 1; return quattro(o,function(at,add,uovo,nastro,s)
  zampe(nastro,m,t-0.9,{{-14,-5,-1,1},{13,-5,2,3}},15,2.9); uovo(0,0,19,18.5,7.2,7.6,m,{t=t}); nastro({{-17,0,22},{-26,1,18},{-31,2,27},{-28,2,33}},1.6,m,{t=t}); zampe(nastro,m,t,{{-13,5,-1,1},{14,5,2,3}},15,3.2)
  for i=-2,2 do nastro({{i*5.6,3,26},{i*5.6+1.2,7,20},{i*5.6+0.4,7.2,15}},function(u) return 0.9-0.6*u end,'p',{t=-2,line=false}) end uovo(20,0,25,6.6,6,5.8,m,{t=t+0.4}); uovo(25,0,22.8,3.6,3.3,2.8,'p',{t=3}); uovo(17.5,-4,30,1.9,1.9,1.9,m,{t=t-1}); uovo(17.5,4,30,1.9,1.9,1.9,m,{t=t-1}) end) end
function A.cinghiale(o) local m,t=o.m or 'e',o.t or -0.6; return quattro(o,function(at,add,uovo,nastro,s)
  zampe(nastro,m,t-0.8,{{-11,-4},{10,-4}},10,2.2); uovo(0,0,16,17,8,9.4,m,{t=t}); uovo(8,0,19,8.5,7.4,8,m,{t=t}); zampe(nastro,m,t,{{-11,5},{11,5}},10,2.4); for i=0,7 do local a=at(-12+i*3.6,0,24.5+2.4*sin(i*0.45)); add(A.foglia(a,at(-15+i*3.6,0,30+2.4*sin(i*0.45)),1.1*s*K,m..'1',{solo=true})) end
  nastro({{13,0,16},{21,0,12.5},{27,0,10.5}},function(u) return 6.4-3*u end,m,{t=t,curva=false}); uovo(28,0,10,1.8,2.8,2.6,'p',{t=1}); nastro({{22,4,10},{25,5.6,12},{25,5.8,17}},function(u) return 1.1-0.8*u end,'p',{t=3}); orecchie(at,add,s,m..'2',13,3.6,22,5,2) end) end
function A.capra(o) local m,t=o.m or 'p',o.t or 1.2; return quattro(o,function(at,add,uovo,nastro,s)
  zampe(nastro,m,t-0.8,{{-9,-3},{8,-3}},12,1.5); uovo(0,0,17,12,5.6,6,m,{t=t}); nastro({{-11,0,20},{-14,0,24}},1.3,m,{t=t,curva=false}); zampe(nastro,m,t,{{-9,3.4},{9,3.4}},12,1.6); nastro({{8,0,20},{13,0,28}},function(u) return 4-1.2*u end,m,{t=t,curva=false}); uovo(16.5,0,29,5,2.8,3,m,{t=t,su=-30})
  for _,l in ipairs{-1,1} do nastro({{13.5,l*1.4,31.5},{11,l*3,38},{5,l*5,39},{3,l*6,34}},function(u) return 1.5-1*u end,'e',{t=0.4}) end nastro({{17.5,0,25.5},{17,0,21}},function(u) return 1.4-1*u end,'p',{t=3,curva=false}) end) end
function A.topo(o) local m,t=o.m or 'p',o.t or 0.4; return quattro(o,function(at,add,uovo,nastro,s) nastro({{-7,0,3},{-14,2,1.5},{-19,0,3}},0.7,'e',{t=1}); uovo(0,0,5,8,4.6,4.8,m,{t=t}); uovo(7,0,6,4.4,3.2,3.2,m,{t=t,su=-16}); uovo(5,-2.6,10,1,2,2.2,m,{t=t-0.6}); uovo(5,2.6,10,1,2,2.2,m,{t=t}) end) end
function A.cammello(o) local m,t=o.m or 'e',o.t or 1; return quattro(o,function(at,add,uovo,nastro,s)
  zampe(nastro,m,t-0.8,{{-13,-4},{12,-4,1,3}},24,2); uovo(0,0,30,18,7.4,7.4,m,{t=t}); uovo(-1,0,37,7.5,5.4,8,m,{t=t}); nastro({{-17,0,31},{-20,1,22}},1.1,m,{t=t,curva=false}); zampe(nastro,m,t,{{-13,4,-1},{13,4,1}},24,2.2); nastro({{14,0,31},{23,0,28},{27,0,38},{28,0,48}},function(u) return 4.6-2.2*u end,m,{t=t}); uovo(32,0,49.5,6.6,3.2,3.2,m,{t=t,su=-14}) end) end
function A.coccodrillo(o) local m,t=o.m or 'c',o.t or -0.8; return quattro(o,function(at,add,uovo,nastro,s) nastro({{-12,0,6},{-26,2,4},{-40,-3,3},{-50,2,2}},function(u) return 5.4-5*u end,m,{t=t}); for _,f in ipairs{-9,9} do nastro({{f,6,5},{f+3,11,3},{f+6,13,1}},1.8,m,{t=t}) end uovo(0,0,7,17,8,5.6,m,{t=t}); for i=0,8 do add(A.foglia(at(-14+i*3.6,0,11.5),at(-16+i*3.6,0,15.4),1.2*s*K,m..'4',{solo=true})) end
  local b=o.bocca and 1 or 0; nastro({{15,0,5},{27,0,3.6},{38,0,3.2}},function(u) return 4.6-2.2*u end,m,{t=t-0.5,curva=false}); nastro({{15,0,8},{27,0,8+4*b},{38,0,8+9*b}},function(u) return 4.4-2.4*u end,m,{t=t+0.4,curva=false}); uovo(17,3,12.6,2,2,2,'p',{t=3}) end) end
-- birds: a goose or swan (hamsa), a peacock, a crow or a vulture (o.nudo), a heron
function A.cigno(o) local m,t=o.m or 'p',o.t or 3; return quattro(o,function(at,add,uovo,nastro,s) if o.ali then for k=0,4 do add(A.foglia(at(2-k*2,-3,12),at(-4-k*5,-24+k*3,26-k*3),3*s,'p4',{solo=true})) end end add(A.foglia(at(-9,0,9),at(-18,0,13),4*s,'p4',{solo=true})); uovo(0,0,8,11.5,6.4,6.6,m,{t=t,su=8}); nastro({{8,0,11},{13,0,17},{10,0,25},{13,0,31}},function(u) return 2.9-1.1*u end,m,{t=t}); uovo(15,0,31.6,3.2,2.4,2.4,m,{t=t}); add(A.foglia(at(17,0,31.4),at(23,0,29.6),1.3*s,'e3',{solo=true}))
  if o.ali then for k=0,4 do add(A.foglia(at(2-k*2,3,12),at(-4-k*5,26-k*3,26-k*3),3.2*s,'p5',{solo=true})) end else add(A.foglia(at(6,5.6,11),at(-13,6,10),4.4*s,'p5',{solo=true,nervo='linea'})) end if o.zampe then nastro({{0,1.5,3},{1,1.5,0}},0.7,'e',{t=1,curva=false}); nastro({{2,-1.5,3},{3,-1.5,0}},0.7,'e',{t=1,curva=false}) end end) end
function A.pavone(o) return quattro(o,function(at,add,uovo,nastro,s) if o.ruota then for i=0,12 do local a=pi*(0.06+0.88*i/12); local q=at(-5,26*cos(a),11+29*sin(a)); add(A.foglia(at(-4,0,9),q,3.6*s,'c'..(i%2==0 and 3 or 2),{solo=true})); local X,Y=A.P(q[1],q[2],q[3]); add(string.format('\\path[fill=e4,draw=c5,line width=0.9] (%.1f,%.1f) circle (%.1f);',X,Y,2.4*s)) end else for k=-2,2 do add(A.foglia(at(-5,0,9),at(-38,k*4,3-abs(k)),3*s,'c'..(3-abs(k)%2),{solo=true,nervo='e4'})) end end
  uovo(0,0,10,9,5,5.6,'c',{t=-0.2,su=14}); nastro({{6,0,13},{9,0,20},{9,0,26}},function(u) return 2.9-1.2*u end,'c',{t=0.2}); uovo(10,0,27.5,2.8,2.3,2.4,'c',{t=0.4}); add(A.foglia(at(12,0,27.4),at(16.5,0,26.2),1*s,'p5',{solo=true})); for k=-1,1 do nastro({{9.6,0,29.6},{9+k*1.6,0,34}},0.3,'e',{t=2,curva=false}) end nastro({{0.5,1.5,5},{1.4,1.5,0}},0.6,'p',{t=1,curva=false}); nastro({{2,-1.5,5},{3,-1.5,0}},0.6,'p',{t=1,curva=false}) end) end
function A.corvo(o) o.m=o.m or 'c'; o.t=o.t or -1.9; if o.nudo then o.m,o.t='p',-1.2 end return A.uccello(o) end
function A.airone(o) local m,t=o.m or 'p',o.t or 2.2; return quattro(o,function(at,add,uovo,nastro,s) nastro({{0,-1,14},{0.6,-1,0}},0.6,'e',{t=0,curva=false}); nastro({{2,1,14},{o.una and 6 or 2.6,1,o.una and 9 or 0}},0.6,'e',{t=0,curva=false}); add(A.foglia(at(-5,0,17),at(-16,0,14),3*s,m..'3',{solo=true})); uovo(0,0,18,9,4.2,4.8,m,{t=t,su=16}); add(A.foglia(at(4,4,20),at(-10,4.4,15),3.2*s,m..'4',{solo=true,nervo='linea'})); nastro({{7,0,21},{11,0,27},{8,0,33},{10,0,38}},function(u) return 1.9-0.6*u end,m,{t=t}); uovo(11.5,0,38.5,2.6,1.9,1.9,m,{t=t}); add(A.foglia(at(13,0,38.4),at(22,0,36),1*s,'e4',{solo=true})) end) end
-- a swarm of bees or a flock far in the sky, on the page
function A.api(X,Y,r,n,o) o=o or {}; for i=1,n do local a=i*2.39996; local q=r*sqrt((i-0.5)/n); A.raw(string.format('\\path[fill=%s,draw=linea,line width=0.3] (%.1f,%.1f) circle (1.5 and 1.1) (%.1f,%.1f) circle (1.1 and 0.8);',o.tinta or 'accento',X+q*cos(a)*1.25,Y+q*sin(a)*0.8,X+q*cos(a)*1.25+1.2,Y+q*sin(a)*0.8-1.5)) end end
function A.stormo(X,Y,s,n,o) o=o or {}; for i=0,n-1 do local k=floor((i+1)/2)*(i%2==0 and 1 or -1); local a,b=X+k*17*s,Y+abs(k)*9*s; A.raw(string.format('\\path[draw=%s,line width=1.4,line cap=round] (%.1f,%.1f) .. controls (%.1f,%.1f) .. (%.1f,%.1f) .. controls (%.1f,%.1f) .. (%.1f,%.1f);',o.tinta or 'p5',a-8*s,b-4*s,a-3*s,b-5*s,a,b,a+3*s,b-5*s,a+8*s,b-4*s)) end end

-- a river along points of the ground; when its last point lies beyond the rim of the island it falls down
function A.fiume(pts,w,o) o=o or {}; local p={} for i,q in ipairs(pts) do p[i]={q[1],q[2],0} end p=liscia(p,10); local a,b={}, {}; local N=#p
  for i=1,N do local u,v=p[max(1,i-1)],p[min(N,i+1)]; local dx,dy=v[1]-u[1],v[2]-u[2]; local n=sqrt(dx*dx+dy*dy); local r=(type(w)=='function' and w((i-1)/(N-1)) or w); a[i]={p[i][1]-dy/n*r,p[i][2]+dx/n*r,o.z or 0.2}; b[i]={p[i][1]+dy/n*r,p[i][2]-dx/n*r,o.z or 0.2} end
  local function taglia(l) local t={} for i,q in ipairs(l) do if A.orlo and i>N/2 and not A.orlo(q[1],q[2]) then local c=t[#t]; for k=1,12 do local m={(c[1]+q[1])/2,(c[2]+q[2])/2,q[3]}; if A.orlo(m[1],m[2]) then c=m else q=m end end t[#t+1]=c; return t,true end t[#t+1]=q end return t,false end
  local ta,fa=taglia(a); local tb,fb=taglia(b); local g={} for _,q in ipairs(ta) do g[#g+1]=q end for i=#tb,1,-1 do g[#g+1]=tb[i] end
  tocca(o.d or -8.8e5,pezzo(g,o.tinta or 'c2','c4',0.9)); local st={} for k=-1,1 do local l={} for i=3,min(#ta,#tb)-1 do local u=0.5+k*0.24+0.05*sin(i*0.7+k); l[#l+1]={ta[i][1]*(1-u)+tb[i][1]*u,ta[i][2]*(1-u)+tb[i][2]*u,0.3} end if #l>1 then st[#st+1]='\\path[draw=c'..(k==0 and 4 or 3)..',line width=0.9] '..A.tikzpath(l)..';' end end tocca((o.d or -8.8e5)+1,table.concat(st))
  if fa and fb and o.cascata~=false then local e,f=ta[#ta],tb[#tb]; local H=o.cascata or 120; local t={e,f} for i=0,6 do local u=i/6; t[#t+1]={f[1]*(1-u)+e[1]*u,f[2]*(1-u)+e[2]*u,-H*(0.9+0.1*sin(i*2.1))} end local s=pezzo(t,o.tinta or 'c2','c4',0.9); for i=1,5 do local u=i/6; local x,y=f[1]*(1-u)+e[1]*u,f[2]*(1-u)+e[2]*u; s=s..'\\path[draw=c'..(3+i%3)..',line width=1] '..A.tikzpath{{x,y,-2},{x,y,-H*(0.55+0.3*abs(sin(i*1.9)))}}..';' end tocca(-8.7e5,s) end end

-- a plain room: floor and two far walls; o.porta / o.finestra = {'x' or 'y', position along the wall, width, height[, sill]}
function A.stanza(r,o) o=o or {}; local H=o.alto or 96; A.box(-r,-r,-10,2*r,2*r,10,o.m or 'p',{dz=-9e5}); local s={} for i=1,(o.n or 6) do local t=-r+2*r*i/((o.n or 6)+1); s[#s+1]='\\path[draw=linea,line width=0.5,opacity=0.55] '..A.tikzpath{{t,-r,0},{t,r,0}}..' '..A.tikzpath{{-r,t,0},{r,t,0}}..';' end A.item(-8.9e5,table.concat(s))
  local m=o.muro or 'p'; local function W(k,t,u) if k=='x' then return {t,-r,u} end return {-r,t,u} end local g={pezzo({W('x',-r,0),W('x',r,0),W('x',r,H),W('x',-r,H)},m..'2','linea',1),pezzo({W('y',-r,0),W('y',r,0),W('y',r,H),W('y',-r,H)},m..'1','linea',1)}
  local function foro(f,porta) if not f then return end local k,t,w,h,b=f[1],f[2],f[3],f[4],porta and 0 or (f[5] or 40); local q={W(k,t-w/2,b),W(k,t+w/2,b)}; for i=0,8 do local u=i*pi/8; q[#q+1]=W(k,t+w/2*cos(u),b+h-w/2+w/2*sin(u)) end g[#g+1]=pezzo(q,f.tinta or 'c1',o.cornice or 'accento',1.3) end foro(o.porta,true); foro(o.finestra)
  for _,l in ipairs{0.86,0.91} do g[#g+1]='\\path[draw=e3,line width=1] '..A.tikzpath{W('y',r,H*l),W('y',-r,H*l),W('x',r,H*l)}..';' end A.item(-8.8e5,table.concat(g)) end

-- objects
function A.catena(p,q,n,o) o=o or {}; local cal=o.cala or 0; for i=0,n-1 do local u=(i+0.5)/n; local X1,Y1=A.P(p[1]+(q[1]-p[1])*u,p[2]+(q[2]-p[2])*u,p[3]+(q[3]-p[3])*u-cal*4*u*(1-u)); local w=(o.w or 4); tocca((o.d or (p[1]+p[2]+p[3])*(1-u)+(q[1]+q[2]+q[3])*u)+0.2,string.format('\\path[draw=%s,line width=%.1f] (%.1f,%.1f) ellipse (%.1f and %.1f);',o.tinta or 'c4',o.linea or 1.5,X1,Y1,i%2==0 and w or w*0.45,w*0.66)) end end
function A.rete(p,q,r,s,n,o) o=o or {}; local g={} local function L2(a,b,c,d) for i=0,n do local u=i/n; local x={a[1]+(b[1]-a[1])*u,a[2]+(b[2]-a[2])*u,a[3]+(b[3]-a[3])*u}; local y={c[1]+(d[1]-c[1])*u,c[2]+(d[2]-c[2])*u,c[3]+(d[3]-c[3])*u}; local z={(x[1]+y[1])/2,(x[2]+y[2])/2,(x[3]+y[3])/2+(o.gonfia or 6)}; g[#g+1]=A.tikzpath(liscia({x,z,y},5)) end end L2(p,q,s,r); L2(p,s,q,r); tocca(o.d or (p[1]+p[2]+p[3]+r[1]+r[2]+r[3])/2,'\\path[draw='..(o.tinta or 'p5')..',line width=0.8] '..table.concat(g,' ')..';') end
function A.ghirlanda(pts,r,m,o) o=o or {}; local p=liscia(pts,o.n or 6); for i,q in ipairs(p) do A.palla(q[1],q[2],q[3],r,(i%3==0) and 'p' or (m or 'e'),{t=(i%3==0) and 3 or 1,d=(o.d or q[1]+q[2]+q[3])+i*0.01,w=0.4}) end end
function A.ciotola(x,y,z,s,o) o=o or {}; A.tornio(x,y,z,{{3*s,0},{7*s,2.4*s},{9*s,7*s}},o.m or 'e',{t=o.t or 0.5,d=o.d}); local X,Y=A.P(x,y,z+7*s); tocca((o.d or x+y+z)+9*s,string.format('\\path[fill=%s,draw=linea,line width=0.6] (%.1f,%.1f) ellipse (%.1f and %.1f);',o.pieno or 'p1',X,Y,8.4*s*K,8.4*s*K*0.577)) end
function A.letto(x,y,z,s,dir,o) o=o or {}; local h=verso(dir); local a,b=abs(h[1]),abs(h[2]); local L1,W1=a*72+b*36,b*72+a*36; for _,p in ipairs{{-1,-1},{1,-1},{-1,1},{1,1}} do A.box(x+p[1]*(L1/2-3)*s-2*s,y+p[2]*(W1/2-3)*s-2*s,z,4*s,4*s,10*s,'e',{dz=-40*s+p[1]+p[2]}) end A.box(x-L1/2*s,y-W1/2*s,z+10*s,L1*s,W1*s,5*s,o.m or 'c',{dz=-36*s}); A.uovo(x+h[1]*28*s,y+h[2]*28*s,z+18*s,(a*6+b*13)*s,(b*6+a*13)*s,4*s,'e',{t=1,d=x+y+z-30*s}) end -- someone lying on it: z+15*s, dir = towards the pillow
function A.lampada(x,y,z,s) A.tornio(x,y,z,{{7*s,0},{6*s,2*s},{1.6*s,4*s},{1.4*s,26*s},{5*s,29*s},{6.4*s,31*s}},'e',{t=0.6,orli={1}}); local X,Y=A.P(x,y,z+32*s); tocca(x+y+z+40*s,string.format('\\path[fill=stella,draw=accento,line width=0.7] (%.1f,%.1f) .. controls (%.1f,%.1f) and (%.1f,%.1f) .. (%.1f,%.1f) .. controls (%.1f,%.1f) and (%.1f,%.1f) .. cycle;',X,Y+2*s,X-6*s,Y-3*s,X-2*s,Y-8*s,X,Y-15*s,X+2*s,Y-8*s,X+6*s,Y-3*s)) end
function A.libro(x,y,z,s,dir,o) o=o or {}; local h=verso(dir); local a,b=abs(h[1]),abs(h[2]); for k=0,3 do A.box(x-(a*16+b*5)*s,y-(b*16+a*5)*s,z+k*1.5*s,(a*32+b*10)*s,(b*32+a*10)*s,1.2*s,k%2==0 and 'p' or 'e',{dz=(o.dz or 0)+k,t=2}) end end -- a palm-leaf manuscript
function A.stendardo(x,y,z,s,dir,o) o=o or {}; local h=verso(dir); A.nastro({{x,y,z},{x,y,z+70*s}},1.1*s,'e',{t=0.4,curva=false}); local t={} for i=0,8 do local u=i/8; t[#t+1]={x+h[1]*34*s*u,y+h[2]*34*s*u,z+(69-3*u+2.4*sin(u*7))*s} end for i=8,0,-1 do local u=i/8; t[#t+1]={x+h[1]*34*s*u,y+h[2]*34*s*u,z+(48+6*u+2.4*sin(u*7))*s} end tocca(o.d or x+y+z+30*s,pezzo(t,(o.m or 'c')..'3','linea',0.8)) end
function A.tenda(x,y,z,s,o) o=o or {}; local m=o.m or 'c'; A.tornio(x,y,z,{{30*s,0},{29*s,26*s},{34*s,27*s},{18*s,42*s},{5*s,58*s},{1.5*s,62*s},{1.5*s,68*s}},m,{t=o.t or 0.4,orli={2,3}}); local a=(o.porta or 45)*pi/180; local t={} for i=0,8 do local b=a+(i-4)*0.085; t[#t+1]={x+30.3*s*cos(b),y+30.3*s*sin(b),z} end t[#t+1]={x+30*s*cos(a),y+30*s*sin(a),z+25*s}; tocca(x+y+z+34*s,pezzo(t,'e1','accento',0.9)) end
function A.mura(x,y,z,s,o) o=o or {}; local m=o.m or 'p'; local r=o.r or 46; for k=0,1 do for i=0,2 do local q=k==0 and {x-r*s+i*r*s,y-r*s} or {x-r*s,y-r*s+i*r*s}; if k==0 or i>0 then A.tornio(q[1],q[2],z,{{9*s,0},{8.4*s,34*s},{10*s,36*s},{10*s,40*s},{5*s,47*s},{0,54*s}},m,{t=0.2,orli={2,3}}) end end end if s>=0.8 then for i=0,2 do A.tempio(x-r*0.4*s+i*r*0.42*s,y-r*0.1*s-(i%2)*r*0.3*s,z,0.42*s) end else for i=0,3 do local a,b=x-r*0.55*s+(i%2)*r*0.6*s,y-r*0.5*s+floor(i/2)*r*0.55*s; A.prism(a,b,z,9*s,(20+6*(i%3))*s,4,'e',{rot=45,w=0.5}); A.tornio(a,b,z+(20+6*(i%3))*s,{{10*s,0},{0,11*s}},'e',{t=0.8}) end end
  A.box(x-r*s,y+r*s-4*s,z,2*r*s,7*s,26*s,m,{dz=10*s}); A.box(x+r*s-4*s,y-r*s,z,7*s,2*r*s,26*s,m,{dz=10*s}); for _,q in ipairs{{x-r*s,y+r*s},{x+r*s,y+r*s},{x+r*s,y-r*s}} do A.tornio(q[1],q[2],z,{{10*s,0},{9.4*s,36*s},{11.4*s,38*s},{11.4*s,42*s},{5*s,50*s},{0,58*s}},m,{t=0.4,orli={2,3},d=q[1]+q[2]+z+30*s}) end
  local X=o.porta=='x' and {x+r*s+3.2*s,y} or {x,y+r*s+3.2*s}; local t={} for i=0,8 do local u=i*pi/8; local c=9*s*cos(u); t[#t+1]=o.porta=='x' and {X[1],X[2]+c,z+12*s+9*s*sin(u)} or {X[1]+c,X[2],z+12*s+9*s*sin(u)} end local a,b=t[1],t[#t]; table.insert(t,1,{a[1],a[2],z}); t[#t+1]={b[1],b[2],z}; tocca(x+y+z+r*s+60*s,pezzo(t,'e1','accento',1)) end
function A.pozzo(x,y,z,s) A.tornio(x,y,z,{{15*s,0},{15*s,11*s},{16.5*s,12*s},{16.5*s,15*s}},'p',{t=0.5,orli={1,2,4}}); local X,Y=A.P(x,y,z+15*s); tocca(x+y+z+20*s,string.format('\\path[fill=c1,draw=c4,line width=0.8] (%.1f,%.1f) ellipse (%.1f and %.1f);',X,Y,12*s*K,12*s*K*0.577)) end
function A.ombrello(p,s,d,o) o=o or {}; A.nastro({p,{p[1],p[2],p[3]+44*s}},0.9*s,'e',{t=0.4,curva=false,d=d}); A.tornio(p[1],p[2],p[3]+38*s,{{21*s,0},{19*s,3*s},{10*s,8*s},{2*s,11*s},{1*s,15*s}},o.m or 'p',{t=o.t or 2.4,d=(d or 0)+0.2,orli={1}}) end
function A.mazza(p,q,s,d) A.nastro({p,q},1.3*s,'e',{t=-0.4,curva=false,d=d}); A.palla(q[1],q[2],q[3],5*s,'e',{t=0.4,d=(d or 0)+0.1}); A.palla(q[1],q[2],q[3]+4.6*s,1.8*s,'e',{t=1.6,d=(d or 0)+0.2}) end
function A.tridente(p,q,s,d) A.nastro({p,q},1*s,'e',{t=0.2,curva=false,d=d}); local u=A.norm{q[1]-p[1],q[2]-p[2],q[3]-p[3]}; local X,Y=A.P(q[1],q[2],q[3]); local X2,Y2=A.P(q[1]+u[1],q[2]+u[2],q[3]+u[3]); local a,b=X2-X,Y2-Y; local n=sqrt(a*a+b*b); a,b=a/n*s,b/n*s; local function w(f,l) return string.format('(%.1f,%.1f)',X+a*f-b*l,Y+b*f+a*l) end tocca((d or 0)+0.3,'\\path[draw=linea,line width='..fm(3.6*s)..',line cap=round] '..w(0,0)..' -- '..w(17,0)..' '..w(15,-8)..' .. controls '..w(2,-9)..' and '..w(2,9)..' .. '..w(15,8)..';\\path[draw=c5,line width='..fm(2.2*s)..',line cap=round] '..w(0,0)..' -- '..w(17,0)..' '..w(15,-8)..' .. controls '..w(2,-9)..' and '..w(2,9)..' .. '..w(15,8)..';') end
function A.vina(p,q,s,d) A.nastro({p,q},1.5*s,'e',{t=0.6,curva=false,d=d}); A.palla(p[1],p[2],p[3],7*s,'e',{t=-0.2,d=(d or 0)-0.1}); A.palla(p[1]+(q[1]-p[1])*0.8,p[2]+(q[2]-p[2])*0.8,p[3]+(q[3]-p[3])*0.8-4*s,4.6*s,'e',{t=0.2,d=(d or 0)-0.1}) end
function A.tamburo(x,y,z,s) A.tornio(x,y,z,{{8*s,0},{11*s,9*s},{8*s,18*s}},'e',{t=0,orli={1,2}}); local X,Y=A.P(x,y,z+18*s); tocca(x+y+z+22*s,string.format('\\path[fill=p5,draw=linea,line width=0.7] (%.1f,%.1f) ellipse (%.1f and %.1f);',X,Y,8*s*K,8*s*K*0.577)) end
function A.cesta(x,y,z,s,o) o=o or {}; A.tornio(x,y,z,{{7*s,0},{10*s,5*s},{11*s,11*s},{12*s,12*s}},'p',{t=1,orli={2,3,4}}); if o.pieno then for i=0,6 do local a=i*2*pi/7; local r=(i==6) and 0 or 6*s; A.palla(x+r*cos(a),y+r*sin(a),z+13*s+(i==6 and 4*s or 0),4*s,o.pieno,{t=0.8,d=x+y+z+14*s+i*0.1+(cos(a)+sin(a))}) end end end
function A.aratro(x,y,z,s,dir) local h=verso(dir); local function q(f,u) return {x+h[1]*f*s,y+h[2]*f*s,z+u*s} end A.nastro({q(-16,26),q(-9,10),q(0,2)},1.9*s,'e',{t=0}); A.nastro({q(-6,7),q(14,12),q(44,20)},1.5*s,'e',{t=0.4}); A.foglia(q(-1,5),q(10,-1),2.6*s,'c4') end
function A.tessitura(x,y,z,s) A.nastro({{x-20*s,y,z},{x-20*s,y,z+44*s}},1.6*s,'e',{curva=false}); A.nastro({{x+20*s,y,z},{x+20*s,y,z+44*s}},1.6*s,'e',{curva=false,d=x+y+z+40*s}); A.nastro({{x-23*s,y,z+42*s},{x+23*s,y,z+42*s}},1.6*s,'e',{curva=false,d=x+y+z+41*s}); local g={} for i=-8,8 do g[#g+1]=A.tikzpath{{x+i*2.2*s,y,z+42*s},{x+i*2.2*s,y,z+4*s}} end tocca(x+y+z+20*s,pezzo({{x-18*s,y,z+4*s},{x+18*s,y,z+4*s},{x+18*s,y,z+20*s},{x-18*s,y,z+20*s}},'c3','linea',0.7)..'\\path[draw=p5,line width=0.5,opacity=0.9] '..table.concat(g,' ')..';') end
A.pezzo=A.pezzo or pezzo
return A
