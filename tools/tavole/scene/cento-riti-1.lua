-- 640 540
local A=ars; A.cx,A.cy=320,318
local function G(u,v) return v+u/1.732, v-u/1.732 end
-- the outline of the ground, to stop the river at its edge
local function orlo(r,sd) return function(u,v) local x,y=G(u,v); local a=math.atan2(y,x); local c,s=math.abs(math.cos(a)),math.abs(math.sin(a)); local m=r*(c^2.6+s^2.6)^(-1/2.6)*(1+0.05*math.sin(3*a+sd)+0.035*math.sin(7*a+sd*2.3)+0.02*math.sin(13*a+sd*5)); local q=math.sqrt(x*x+y*y); if q>m then x,y=x*m/q,y*m/q end return x,y,q>m end end
A.stelle(54,640,230); A.luna(96,92,30,{fase=0.4})
A.isola(200,200,{fondo=100,seme=6})
-- the Sarasvatī, from the far edge to the right, where it falls
local K=orlo(200,6)
do local p,g={},{} for _,q in ipairs(A.liscia({{-96,-230},{-50,-170},{20,-120},{104,-78},{190,-50},{260,-34},{330,-22}},10)) do local x,y=K(q[1],q[2]); p[#p+1]={x,y} end
  for _,q in ipairs(A.liscia({{330,20},{256,8},{170,-14},{92,-40},{10,-82},{-70,-136},{-130,-200}},10)) do local x,y=K(q[1],q[2]); p[#p+1]={x,y} end A.acqua(p,{tinta='c2',curva=false}) end
for i,q in ipairs{{-20,-134},{30,-100},{92,-64},{150,-40},{206,-20}} do local X,Y=A.P(G(q[1],q[2])); A.item(-9e5+3,string.format('\\path[draw=ciano,line width=1,line cap=round,opacity=0.8] (%.1f,%.1f) .. controls (%.1f,%.1f) and (%.1f,%.1f) .. (%.1f,%.1f);',X-12,Y,X-4,Y-3,X+4,Y+3,X+12,Y)) end
A.prato(188,188,26,{no={{30,70,110},{-60,-60,130},{60,-60,110},{160,-60,90}}})
-- the fires, one after another along the bank
for r=0,2 do for i=0,10 do local t=i/10; local u=-96-26*r+(300+10*r)*t^1.05; local v=-106+30*r+(140-6*r)*t^0.72; local x,y=G(u,v); A.fuoco(x,y,0,0.62+0.55*t) end end
-- the post and the horse
local x,y=G(-206,18); A.box(x-5,y-5,0,10,10,92,'e',{t=0}); A.box(x-8,y-8,92,16,16,7,'e')
x,y=G(-138,44); local c=A.cavallo{x=x,y=y,s=1.95,dir=-30,m='c',t=0.9}
local ix,iy=G(-16,74); local at=A.persona{x=ix,y=iy,s=2.6,dir=-35,veste='e',t=0.6,capo='corona',dx={14,5,34},sx={-6,-9,26},fascia='p'}
-- the priest instructs him
x,y=G(112,92); A.persona{x=x,y=y,s=2.15,dir=135,veste='p',t=1.4,capo='crocchia',barba='p',dx={12,6,30},sx={13,-7,54},fascia='e'}
A.flush(); A.fine()
