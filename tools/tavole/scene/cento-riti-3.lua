-- 640 530
local A=ars; A.cx,A.cy=320,320
local function G(u,v) return v+u/1.732, v-u/1.732 end
A.luna(470,92,42); A.stelle(40,640,240); A.nuvola(428,122,1); A.nuvola(150,70,0.8)
A.isola(204,204,{fondo=96,seme=10})
local x,y=G(216,-70); A.monte(x,y,0,56,104,{neve=true,seme=4,d=-240}); x,y=G(160,-108); A.monte(x,y,0,44,66,{seme=7,d=-250})
A.prato(190,190,40,{no={{20,20,90}}})
-- the enclosure with its fire and the empty post
local cx,cy=G(-140,-90); local P={} for i=0,13 do local a=i*2*math.pi/14; P[#P+1]={cx+56*math.cos(a),cy+56*math.sin(a)} end
for i,p in ipairs(P) do if i~=1 and i~=14 then A.box(p[1]-2,p[2]-2,0,4,4,26,'e',{w=0.6}) end local q=P[i%14+1]; if i~=14 and i~=1 and i~=13 then A.stroke3({{p[1],p[2],19},{q[1],q[2],19}},'linea',1.4) end end
A.box(cx-4,cy-4,0,8,8,66,'e',{}); A.fuoco(cx-30,cy+18,0,1.2)
A.nastro({{cx+4,cy,52},{cx+14,cy-4,40},{cx+18,cy-4,16},{cx+30,cy+4,2}},1.6,'c',{t=1,d=cx+cy+70})
-- the thief, ash and bones upon him, drags the horse away
x,y=G(56,18); local h=A.cavallo{x=x,y=y,s=2.15,dir=-26,corsa=true,m='c',t=1}
x,y=G(182,70); local k=A.persona{x=x,y=y,s=2.4,dir=-30,veste='e',t=-0.6,capo='crocchia',barba='p',dx={14,8,40},sx={-12,-6,40}}
A.nastro({h(30,3,42),h(38,0,30),k(-12,-6,40)},1.7,'e',{t=1.6,d=170})
do local function at(a,r,u) a=a*math.pi/180; return {x+2.4*r*math.cos(a),y+2.4*r*math.sin(a),2.4*u} end
  for i=0,7 do local u=43-4.6*math.sin((i+0.5)*math.pi/8); local p=at(-44+i*22,u>41.5 and 8.8-(u-41.5) or 9,u); local X,Y=A.P(p[1],p[2],p[3]); A.item(x+y+70,string.format('\\path[draw=chiaro,line width=2.6,line cap=round] (%.1f,%.1f) -- (%.1f,%.1f);',X,Y-2,X,Y+4)) end
  for _,w in ipairs{{20,8.5},{14,9.5}} do local t={} for i=0,8 do local p=at(-35+i*20,w[2]+0.3,w[1]); local X,Y=A.P(p[1],p[2],p[3]); t[#t+1]=string.format('(%.1f,%.1f)',X,Y) end A.item(x+y+70,'\\path[draw=grigio,line width=1.8,line cap=round,opacity=0.75] '..table.concat(t,' -- ')..';') end end
-- garments thrown away as he fled
local function panno(u,v,s,a,t1,t2) local X,Y=A.P(G(u,v)); A.item(2*v-10,string.format('\\begin{scope}[shift={(%.1f,%.1f)},yscale=0.72,rotate=%d,scale=%.2f]\\path[fill=%s,draw=linea,line width=0.9,line join=round] (-7,-24) .. controls (-3,-20) and (3,-20) .. (7,-24) .. controls (16,-22) and (26,-16) .. (38,-6) -- (31,8) .. controls (24,2) and (16,-4) .. (10,-6) .. controls (11,10) and (17,26) .. (24,42) .. controls (16,50) and (10,40) .. (2,46) .. controls (-6,51) and (-14,42) .. (-22,43) .. controls (-16,26) and (-11,10) .. (-10,-6) .. controls (-17,-3) and (-25,4) .. (-32,10) -- (-38,-4) .. controls (-26,-15) and (-16,-22) .. (-7,-24) -- cycle;\\path[draw=%s,line width=1.3,line cap=round,line join=round] (-7,-24) -- (2,-8) -- (7,-24) (2,-8) .. controls (1,10) and (4,28) .. (2,46) (-6,6) .. controls (-7,18) and (-11,28) .. (-13,38) (9,8) .. controls (10,20) and (13,28) .. (16,38);\\end{scope}',X,Y,a,s,t1,t2)) end
panno(-30,66,0.82,-32,'e4','e5'); panno(32,112,0.9,24,'c3','c5'); panno(112,92,0.8,-20,'p5','grigio')
-- the king's son pursues him with the bow
x,y=G(-120,88); local b=A.persona{x=x,y=y,s=2.0,dir=-38,veste='c',t=0.2,capo='tiara',dx={-4,8,40},sx={15,-3,40},fascia='e'}
local p=b(17,-3,41); A.arco(p,2.0,-38,x+y+44); A.nastro({b(-4,6,41),b(22,-3,41)},1.3,'e',{t=2,d=x+y+70,curva=false})
A.flush(); A.fine()
