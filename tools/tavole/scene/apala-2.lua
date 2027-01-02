-- 640 590
local A=ars; local pi,cos,sin=math.pi,math.cos,math.sin; A.cx,A.cy=320,376
local function G(X,Y,z) local u,v=(X-A.cx)/0.866,(Y-A.cy+(z or 0))*2; return (u+v)/2,(v-u)/2 end
-- her skin is rough like a lizard's: scales run over the dress
local function squame(at,x,y,s,d,col) local R={{0,11.8},{14,9.6},{26,7.6},{31,8},{37,9.3},{41,9}}; local t={} for k=0,8 do local u=3+k*4.4; local r=9 for i=1,#R-1 do if u>=R[i][1] and u<=R[i+1][1] then r=R[i][2]+(R[i+1][2]-R[i][2])*(u-R[i][1])/(R[i+1][1]-R[i][1]) end end
    for j=0,6 do local w=(-28+(j+(k%2)*0.5)*22)*math.pi/180; if w<2.2 then local X,Y=A.P(x+r*s*math.cos(w),y+r*s*math.sin(w),s*u); local q=1.7*s*math.max(0.4,math.cos(w-math.pi/4)); t[#t+1]=string.format('(%.1f,%.1f) .. controls (%.1f,%.1f) and (%.1f,%.1f) .. (%.1f,%.1f)',X-q,Y,X-q*0.7,Y+1.7*s,X+q*0.7,Y+1.7*s,X+q,Y) end end end
  A.item(d,'\\path[draw='..(col or 'c5')..',line width=0.9,line cap=round,opacity=0.7] '..table.concat(t,' ')..';') end
A.stelle(40,640,230); A.nuvola(96,96,1); A.nuvola(540,74,0.8)
A.isola(204,204,{fondo=110,seme=12})
A.prato(190,190,30,{seme=11,no={{50,50,110},{-60,-60,60}}})
-- the houses, where he looks for someone who will give him a drink
for _,q in ipairs{{96,318,1.5,75},{196,266,1.55,60},{322,236,1.45,45},{446,262,1.6,30},{548,316,1.5,15}} do local x,y=G(q[1],q[2]); A.capanna(x,y,0,q[3],{porta=q[4],luce=true}) end
-- his steps go from door to door
for _,c in ipairs{{{130,346},{166,346},{206,318}},{{222,312},{268,312},{318,280}},{{336,282},{390,322},{430,300}},{{446,306},{446,350},{430,410}}} do local p=A.liscia(c,5); for i,q in ipairs(p) do if i>1 then A.item(-6e5,string.format('\\path[fill=p1,opacity=0.85] (%.1f,%.1f) ellipse (3.4 and 1.7);',q[1]+(i%2)*5,q[2]-(i%2)*3)) end end end
-- the two of them, and the drop
local s=3.6; local x,y=G(230,458); local at=A.persona{x=x,y=y,s=s,dir=-40,veste='c',t=-0.1,capo='lunghi',tp=1.8,sx={17,-4,44},d=300}; squame(at,x,y,s,301)
A.nastro({at(0,6.4,38),at(5,10,27),at(9,8,16)},function(u) return s*(2.5-0.9*u) end,'p',{t=1.8,d=307})
A.nastro({at(8,8.5,24),at(9,8,16),at(12,8,8),at(17,8,2)},function(u) return 3.6-1.6*u end,'c',{t=1.8,d=306}); for k,f in ipairs{{{9,8,15},{14,13,15}},{{10,8,12},{8,11,4}},{{12,8,8},{18,11,9}},{{14,8,5},{13,11,-2}}} do A.foglia(at(f[1][1],f[1][2],f[1][3]),at(f[2][1],f[2][2],f[2][3]),5,'c'..(4+k%2),{line='ciano',w=1,nervo='c2',d=306.5}) end
x,y=G(414,458); A.persona{x=x,y=y,s=3.5,dir=140,veste='e',t=0.6,capo='corona',tp=1.8,fascia='c',dx={15,5,40},sx={15,-5,41},d=300}
local X,Y=322,278; for k,r in ipairs{20,34,48} do A.item(310,string.format('\\path[draw=ciano,line width=1,opacity=%.2f] (%.1f,%.1f) circle (%d);',1-0.27*k,X,Y,r)) end
A.item(311,string.format('\\path[fill=c5,draw=ciano,line width=1.5] (%.1f,%.1f) .. controls (%.1f,%.1f) and (%.1f,%.1f) .. (%.1f,%.1f) .. controls (%.1f,%.1f) and (%.1f,%.1f) .. cycle;',X,Y-16,X+4,Y-5,X+12,Y+1,X,Y+11,X-12,Y+1,X-4,Y-5))
A.flush(); A.fine()
