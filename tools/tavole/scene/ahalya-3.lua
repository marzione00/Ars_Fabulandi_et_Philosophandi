-- 640 585
local A=ars; local pi,cos,sin=math.pi,math.cos,math.sin; A.cx,A.cy=320,388
local function G(X,Y,z) local u,v=(X-A.cx)/0.866,(Y-A.cy+(z or 0))*2; return (u+v)/2,(v-u)/2 end
A.stelle(60,640,300); A.luna(118,96,34,{fase=0.55})
A.isola(202,202,{fondo=110,seme=15})
for _,q in ipairs{{330,258,54,120,4},{420,262,70,190,1},{524,290,62,150,6}} do local x,y=G(q[1],q[2]); A.monte(x,y,0,q[3],q[4],{seme=q[5],n=9,neve=true,d=-460+q[2]}) end
-- the path of the ascetic towards the mountains
local P={{300,430},{346,392},{398,372},{420,340},{470,318}}; for i,q in ipairs(A.liscia(P,5)) do A.item(-6e5,string.format('\\path[fill=p1,opacity=0.85] (%.1f,%.1f) ellipse (3.6 and 1.8);',q[1]+(i%2)*6,q[2]-(i%2)*3)) end
local x,y=G(474,324); A.persona{x=x,y=y,s=1.15,dir='-y',veste='p',t=1,capo='crocchia',tp=1.7,dx={9,4,34},d=300}; 
-- the empty hut, the ring of ash
x,y=G(120,330); A.capanna(x,y,0,2.2,{porta=40})
A.prato(190,190,36,{seme=8,no={{40,60,110},{90,-60,40}}})
local ax,ay=G(262,452); for k,r in ipairs{106,94,80} do A.item(-5.9e5+k,A.pezzo((function() local t={} for i=0,35 do local u=i*pi/18; local q=r*(1+0.05*sin(5*u+k)+0.03*sin(9*u)); local X,Y=A.P(ax+q*cos(u),ay+q*sin(u),0.3); t[#t+1]={X,Y} end return t end)(),({'p4','p5','grigio'})[k],nil,nil,k==3 and 0.38 or nil)) end
-- Ahalyā, whom nobody can see, lies in it
local function ombra(q) return (q:gsub('fill=%w+','fill=c1'):gsub('draw=([pec]%d)','draw=c1'):gsub('draw=linea,line width=[%d.]+','draw=c5,line width=1.5')) end
local function w(t) return function(u) local v=u*(#t-1); local i=math.min(#t-2,math.floor(v)); return t[i+1]+(t[i+2]-t[i+1])*(v-i) end end
local o={solo=true,t=0}
A.item(300,ombra(A.nastro({{186,438},{172,446},{160,458},{150,474}},w{9,8,6,2},'e',o)))
A.item(301,ombra(A.nastro({{206,444},{226,446},{254,450},{286,449},{322,452},{362,452}},w{5,15,11.5,17,15,19},'c',o)))
A.item(302,ombra(A.uovo(select(1,G(190,446)),select(2,G(190,446)),0,13,13,13,'p',o)))
A.item(303,ombra(A.nastro({{230,442},{252,460},{280,456}},w{5.5,4.6,3.8},'p',o)))
A.item(303,ombra(A.nastro({{226,452},{208,470},{186,474}},w{5,4.4,3.6},'p',o)))
-- the wind that feeds her
for k,q in ipairs{{96,396,1},{150,372,0.8},{286,404,0.9}} do local X,Y,z=q[1],q[2],q[3]; A.item(500+k,string.format('\\path[draw=ciano,line width=1.5,line cap=round,opacity=0.85] (%.1f,%.1f) .. controls (%.1f,%.1f) and (%.1f,%.1f) .. (%.1f,%.1f) .. controls (%.1f,%.1f) and (%.1f,%.1f) .. (%.1f,%.1f) .. controls (%.1f,%.1f) and (%.1f,%.1f) .. (%.1f,%.1f);',X,Y,X+40*z,Y-16*z,X+70*z,Y+14*z,X+112*z,Y-6*z,X+136*z,Y-18*z,X+124*z,Y-38*z,X+108*z,Y-28*z,X+98*z,Y-20*z,X+108*z,Y-10*z,X+116*z,Y-17*z)) end
local t={} for i=1,34 do t[#t+1]=string.format('(%.1f,%.1f) circle (%.1f)',130+(i*67.3)%250,356+(i*41.9)%120,0.9+(i%3)*0.5) end A.item(499,'\\path[fill=grigio] '..table.concat(t,' ')..';')
A.flush(); A.fine()
