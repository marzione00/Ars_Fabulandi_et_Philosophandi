-- Isometric scenes for TikZ: x goes down to the right, y down to the left, z up, as in the symbols of the site.
local A={}
local C,S=math.sqrt(3)/2,0.5
local pi,cos,sin,sqrt,abs,floor,max,min=math.pi,math.cos,math.sin,math.sqrt,math.abs,math.floor,math.max,math.min
A.cx,A.cy,A.k=320,210,1
local L={0.42,0.10,0.90}; do local n=sqrt(L[1]^2+L[2]^2+L[3]^2); for i=1,3 do L[i]=L[i]/n end end
local faces,voci={}, {}
local out=function(s) tex.sprint(s) end
local f=function(v) return string.format('%.2f',v) end
function A.P(x,y,z) return A.cx+(x-y)*C*A.k, A.cy+(x+y)*S*A.k-(z or 0)*A.k end
local function norm(a) local n=sqrt(a[1]^2+a[2]^2+a[3]^2); if n==0 then return {0,0,1} end return {a[1]/n,a[2]/n,a[3]/n} end
function A.shade(m,n,t0) -- material and normal: one of five tones
  local d=max(0,n[1]*L[1]+n[2]*L[2]+n[3]*L[3]); local i=floor(0.35+d*5.1)+(t0 or 0); return m..max(1,min(5,i)) end
local function tikzpath(pts,close)
  local t={} for i,p in ipairs(pts) do local x,y=p[1],p[2]; if p[3] then x,y=A.P(p[1],p[2],p[3]) end t[i]='('..f(x)..','..f(y)..')' end
  return table.concat(t,' -- ')..(close and ' -- cycle' or '') end
-- a face: points in space, tone, options; kept until A.flush, which paints them from the farthest to the nearest
function A.face(pts,tone,o) o=o or {}
  local d=0 for _,p in ipairs(pts) do d=d+p[1]+p[2]+p[3] end
  faces[#faces+1]={d=d/#pts+(o.dz or 0),n=#faces,s='\\path[fill='..tone..(o.line and (',draw='..o.line..',line width='..(o.w or 0.9)) or (',draw='..tone..',line width=0.35'))..(o.op and (',opacity='..o.op) or '')..'] '..tikzpath(pts,true)..';'} end
function A.stroke3(pts,col,w,o) o=o or {} -- a line in space, sorted with the faces, piece by piece
  for i=1,#pts-1 do local p,q=pts[i],pts[i+1]
    faces[#faces+1]={d=(p[1]+p[2]+p[3]+q[1]+q[2]+q[3])/2+(o.dz or 0.6),n=#faces,s='\\path[draw='..col..',line width='..w..',line cap=round'..(o.op and (',opacity='..o.op) or '')..'] '..tikzpath({p,q})..';'} end end
function A.flush() table.sort(faces,function(a,b) if abs(a.d-b.d)>1e-6 then return a.d<b.d end return a.n<b.n end)
  for _,x in ipairs(faces) do out(x.s) end faces={} end
-- immediate drawing, above what has been painted
function A.line(pts,col,w,o) o=o or {}
  out('\\path[draw='..col..',line width='..w..',line cap=round,line join=round'..(o.dash and (',dash pattern=on '..o.dash..' off '..(o.gap or o.dash)) or '')..(o.op and (',opacity='..o.op) or '')..'] '..tikzpath(pts,o.close)..';') end
function A.fill(pts,tone,o) o=o or {}
  out('\\path[fill='..tone..(o.line and (',draw='..o.line..',line width='..(o.w or 1)..',line join=round') or '')..(o.op and (',opacity='..o.op) or '')..'] '..tikzpath(pts,true)..';') end
function A.ring(x,y,z,r,a,b,n) local t={} a=a or 0; b=b or 360; n=n or 72 for i=0,n do local u=(a+(b-a)*i/n)*pi/180; t[#t+1]={x+r*cos(u),y+r*sin(u),z} end return t end
function A.box(x,y,z,w,d,h,m,o) o=o or {}; local ln=o.line or 'linea'; local lw=o.w or 0.9
  local g={line=ln,w=lw,dz=o.dz,op=o.op}
  A.face({{x,y+d,z},{x+w,y+d,z},{x+w,y+d,z+h},{x,y+d,z+h}},o.left or A.shade(m,{0,1,0}),g)
  A.face({{x+w,y,z},{x+w,y+d,z},{x+w,y+d,z+h},{x+w,y,z+h}},o.right or A.shade(m,{1,0,0}),g)
  A.face({{x,y,z+h},{x+w,y,z+h},{x+w,y+d,z+h},{x,y+d,z+h}},o.top or A.shade(m,{0,0,1}),g) end
-- a solid of revolution: profile {{r,z},...} from the bottom up
function A.lathe(cx,cy,cz,pr,m,o) o=o or {}; local n=o.n or 56
  local a0,a1=(o.a0 or 0)*pi/180,(o.a1 or 360)*pi/180
  for j=1,#pr-1 do local r0,z0,r1,z1=pr[j][1],pr[j][2],pr[j+1][1],pr[j+1][2]; local dr,dz=r1-r0,z1-z0
    for i=0,n-1 do local u,v=a0+(a1-a0)*i/n,a0+(a1-a0)*(i+1)/n; local w=(u+v)/2
      local nn=norm({dz*cos(w),dz*sin(w),-dr}); local vis=nn[1]+nn[2]+nn[3]
      local pts={{cx+r0*cos(u),cy+r0*sin(u),cz+z0},{cx+r0*cos(v),cy+r0*sin(v),cz+z0},{cx+r1*cos(v),cy+r1*sin(v),cz+z1},{cx+r1*cos(u),cy+r1*sin(u),cz+z1}}
      if vis>=0 then A.face(pts,A.shade(m,nn,o.t),{dz=o.dz,op=o.op})
      elseif o.inside then A.face(pts,A.shade(o.inside,{-nn[1],-nn[2],-nn[3]},o.ti),{dz=o.dz,op=o.op}) end end end end
function A.sil(cx,cy,cz,pr,col,w,o) -- the outline of a solid of revolution
  local l,r={}, {}
  for j=1,#pr do local a=pr[max(1,j-1)]; local b=pr[min(#pr,j+1)]; local dr,dz=b[1]-a[1],b[2]-a[2]
    local q=dr/(dz*sqrt(2)); if dz~=0 and abs(q)<=1 then local d=math.acos(q); local R,z=pr[j][1],pr[j][2]
      l[#l+1]={cx+R*cos(pi/4+d),cy+R*sin(pi/4+d),cz+z}; r[#r+1]={cx+R*cos(pi/4-d),cy+R*sin(pi/4-d),cz+z} end end
  if #l>1 then if o and o.sort then A.stroke3(l,col,w,{dz=o.sort}); A.stroke3(r,col,w,{dz=o.sort}) else A.line(l,col,w); A.line(r,col,w) end end end
-- a height field on a grid, cut by keep(x,y)
function A.field(x0,x1,y0,y1,nx,ny,h,m,o) o=o or {}; local hx,hy=(x1-x0)/nx,(y1-y0)/ny
  for i=0,nx-1 do for j=0,ny-1 do local x,y=x0+i*hx,y0+j*hy
    if not o.keep or o.keep(x+hx/2,y+hy/2) then local e=0.01
      local n=norm({-(h(x+hx/2+e,y+hy/2)-h(x+hx/2-e,y+hy/2))/(2*e)*(o.ex or 1),-(h(x+hx/2,y+hy/2+e)-h(x+hx/2,y+hy/2-e))/(2*e)*(o.ex or 1),1})
      A.face({{x,y,h(x,y)},{x+hx,y,h(x+hx,y)},{x+hx,y+hy,h(x+hx,y+hy)},{x,y+hy,h(x,y+hy)}},A.shade(m,n,o.t),{op=o.op,dz=o.dz}) end end end end
-- a flame standing on a point of space: three tongues, one inside another
function A.flame(x,y,z,s) local X,Y=A.P(x,y,z)
  local function t(k,dx) local q=s*k; return string.format('(%.2f,%.2f) .. controls (%.2f,%.2f) and (%.2f,%.2f) .. (%.2f,%.2f) .. controls (%.2f,%.2f) and (%.2f,%.2f) .. cycle',X,Y,X-q*0.62,Y-q*0.05,X-q*0.42,Y-q*0.62,X+dx*q,Y-q*1.5,X+q*0.10,Y-q*0.95,X+q*0.72,Y-q*0.25) end
  out('\\path[fill=e3,draw=accento,line width='..f(0.9)..',line join=round] '..t(1,0.10)..';'); out('\\path[fill=e5] '..t(0.66,0.06)..';'); out('\\path[fill=chiaro] '..t(0.33,0.02)..';') end
function A.arrowhead(x,y,a,s,col) local u=a*pi/180; local function r(dx,dy) return {x+dx*cos(u)-dy*sin(u),y+dx*sin(u)+dy*cos(u)} end
  A.fill({r(0,0),r(-s,s*0.42),r(-s*0.72,0),r(-s,-s*0.42)},col) end
-- a name: its place is written beside the drawing, because the page sets the words in its own type and language
function A.voce(x,y,it,en,side,cls) voci[#voci+1]=string.format('{"x":%.1f,"y":%.1f,"it":%q,"en":%q,"lato":%q,"tinta":%q}',x,y,it,en,side or 'middle',cls or '') end

-- a turned piece with its outline: o.rims lists the points of the profile where an edge is drawn
function A.turned(cx,cy,cz,pr,m,o) o=o or {}; A.lathe(cx,cy,cz,pr,m,o); local col,w=o.line or 'linea',o.w or 0.8
  A.sil(cx,cy,cz,pr,col,w,{sort=(o.dz or 0)+1.5})
  for _,j in ipairs(o.rims or {}) do local full=o.full and o.full[j]; A.stroke3(A.ring(cx,cy,cz+pr[j][2],pr[j][1],full and 0 or -45,full and 360 or 135,40),col,w,{dz=(o.dz or 0)+(full and 1 or 1.5)}) end end
function A.prism(cx,cy,z,r,h,n,m,o) o=o or {}; local top={}; local a0=(o.rot or 0)*pi/180
  for i=0,n-1 do local u,v=a0+i*2*pi/n,a0+(i+1)*2*pi/n; local nx,ny=cos((u+v)/2),sin((u+v)/2); top[#top+1]={cx+r*cos(u),cy+r*sin(u),z+h}
    if nx+ny>1e-6 then A.face({{cx+r*cos(u),cy+r*sin(u),z},{cx+r*cos(v),cy+r*sin(v),z},{cx+r*cos(v),cy+r*sin(v),z+h},{cx+r*cos(u),cy+r*sin(u),z+h}},A.shade(m,{nx,ny,0}),{line=o.line or 'linea',w=o.w or 0.8,dz=o.dz}) end end
  A.face(top,o.top or A.shade(m,{0,0,1}),{line=o.line or 'linea',w=o.w or 0.8,dz=(o.dz or 0)+h/2}) end
function A.sphere(x,y,z,r,m,o) o=o or {}; local pr={} for i=0,14 do local u=-pi/2+pi*i/14; pr[#pr+1]={r*cos(u),r*sin(u)} end A.revolve(x,y,z,pr,m,{nu=32,d=x+y+z+(o.dz or 0),t=o.t})
  local X,Y=A.P(x,y,z); local t={} for i=0,40 do local u=i*pi/20; t[#t+1]={X+r*1.2247*cos(u),Y+r*1.2247*sin(u)} end faces[#faces+1]={d=x+y+z+r+(o.dz or 0),n=#faces,s='\\path[draw='..(o.line or 'linea')..',line width='..(o.w or 0.8)..'] '..tikzpath(t)..';'} end
-- a tube along a line of points
function A.tube(pts,r,m,o) o=o or {}; local n=o.n or 12; local rg={}
  for i,p in ipairs(pts) do local a,b=pts[max(1,i-1)],pts[min(#pts,i+1)]; local t=norm({b[1]-a[1],b[2]-a[2],b[3]-a[3]}); local up=abs(t[3])>0.9 and {1,0,0} or {0,0,1}
    local u=norm({t[2]*up[3]-t[3]*up[2],t[3]*up[1]-t[1]*up[3],t[1]*up[2]-t[2]*up[1]}); local v={t[2]*u[3]-t[3]*u[2],t[3]*u[1]-t[1]*u[3],t[1]*u[2]-t[2]*u[1]}
    local R=type(r)=='function' and r((i-1)/(#pts-1)) or r; rg[i]={} for k=0,n-1 do local w=2*pi*k/n; local c,s=cos(w),sin(w); rg[i][k]={p={p[1]+R*(u[1]*c+v[1]*s),p[2]+R*(u[2]*c+v[2]*s),p[3]+R*(u[3]*c+v[3]*s)},n={u[1]*c+v[1]*s,u[2]*c+v[2]*s,u[3]*c+v[3]*s}} end end
  for i=1,#pts-1 do for k=0,n-1 do local q=(k+1)%n; local a,b,c,d=rg[i][k],rg[i][q],rg[i+1][q],rg[i+1][k]; local nn=norm({a.n[1]+b.n[1]+c.n[1]+d.n[1],a.n[2]+b.n[2]+c.n[2]+d.n[2],a.n[3]+b.n[3]+c.n[3]+d.n[3]})
    if nn[1]+nn[2]+nn[3]>-0.05 then A.face({a.p,b.p,c.p,d.p},(o.tone and o.tone(i,k,nn)) or A.shade(m,nn,o.t),{dz=o.dz}) end end end end
function A.raw(s) out(s) end
function A.item(d,s) faces[#faces+1]={d=d,n=#faces,s=s} end -- a finished drawing with its depth
A.L,A.C,A.S=L,C,S; A.tikzpath=tikzpath; A.norm=norm

-- a smooth surface: P(u,v) gives the point, N(u,v) the normal. The tones are level sets, so their edges are curves.
-- It is one body, painted at the depth o.d, and it must not hide itself.
function A.surface(Pf,Nf,nu,nv,m,o) o=o or {}; local sc,fc,pt={}, {}, {}
  for i=0,nu do sc[i],fc[i],pt[i]={}, {}, {} for j=0,nv do local u,v=i/nu,j/nv; local p=Pf(u,v); local n=norm(Nf and Nf(u,v) or {0,0,1}); local X,Y=A.P(p[1],p[2],p[3])
    pt[i][j]={X,Y}; local d=n[1]*L[1]+n[2]*L[2]+n[3]*L[3]; sc[i][j]=0.35+max(d,-0.3)*5.1+(o.t or 0); fc[i][j]=o.all and 1 or (n[1]+n[2]+n[3]) end end
  local function level(g,th,tone) local buf={}
    for j=0,nv-1 do local i=0 while i<nu do
      local q={{i,j},{i+1,j},{i+1,j+1},{i,j+1}}; local function val(c) return g[c[1]][c[2]]-th end
      local full=val(q[1])>=0 and val(q[2])>=0 and val(q[3])>=0 and val(q[4])>=0
      if full then local k=i+1 while k<nu and g[k+1][j]>=th and g[k+1][j+1]>=th do k=k+1 end
        local t={} for a=i,k do t[#t+1]=pt[a][j] end for a=k,i,-1 do t[#t+1]=pt[a][j+1] end buf[#buf+1]=tikzpath(t,true); i=k
      else local t={} for a=1,4 do local c,e=q[a],q[a%4+1]; local x,y=val(c),val(e); local p1,p2=pt[c[1]][c[2]],pt[e[1]][e[2]]
          if x>=0 then t[#t+1]=p1 end if (x>=0)~=(y>=0) then local s=x/(x-y); t[#t+1]={p1[1]+(p2[1]-p1[1])*s,p1[2]+(p2[2]-p1[2])*s} end end
        if #t>2 then buf[#buf+1]=tikzpath(t,true) end i=i+1 end end end
    if #buf>0 then return '\\path[fill='..tone..',draw='..tone..',line width=0.3'..(o.op and (',opacity='..o.op) or '')..'] '..table.concat(buf,' ')..';' end return '' end
  local r=level(fc,0,m..'1'); for i=0,nu do for j=0,nv do if fc[i][j]<0 then sc[i][j]=-9 end end end
  for k=2,5 do r=r..level(sc,k,m..k) end
  faces[#faces+1]={d=o.d or 0,n=#faces,s=r} end
function A.revolve(cx,cy,cz,pr,m,o) o=o or {}; local n=#pr-1 -- a smooth solid of revolution
  local function at(v) local t=v*n; local j=min(n-1,floor(t)); local w=t-j; local a,b=pr[j+1],pr[j+2]; return a[1]+(b[1]-a[1])*w,a[2]+(b[2]-a[2])*w end
  local function nor(u,v) local r0,z0=at(max(0,v-0.5/n)); local r1,z1=at(min(1,v+0.5/n)); local w=(u*360-135)*pi/180; return {(z1-z0)*cos(w),(z1-z0)*sin(w),r0-r1} end
  A.surface(function(u,v) local r,z=at(v); local w=(u*360-135)*pi/180; return {cx+r*cos(w),cy+r*sin(w),cz+z} end,nor,o.nu or 72,o.nv or n,m,{d=o.d or (cx+cy+cz),t=o.t,op=o.op}) end
-- the names travel inside the PDF, in its information dictionary
function A.fine() local j='['..table.concat(voci,',')..']'; pdf.setinfo('/Voci <'..j:gsub('.',function(c) return string.format('%02x',c:byte()) end)..'>') end
return A
