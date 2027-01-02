-- 640 680
local A=ars; A.cx,A.cy=320,480
local function G(u,v) return v+u/1.732, v-u/1.732 end
A.stelle(40,640,360)
-- one hundred small lights, one for each rite
do local s={} for i=0,99 do local a=i*math.pi/50; s[#s+1]=string.format('(%.1f,%.1f) -- (%.1f,%.1f)',320+150*math.cos(a),182+150*math.sin(a),320+160*math.cos(a),182+160*math.sin(a)) end A.raw('\\path[draw=accento,line width=2.4,line cap=round] '..table.concat(s,' ')..';') end
A.raw('\\path[draw=accento,line width=0.7,opacity=0.5] (320,182) circle (140) (320,182) circle (170);')
A.nube(0,0,210,1.9)
A.persona{x=0,y=0,z=222,s=3.1,dir=45,veste='e',t=0.6,capo='corona',posa='seduto',dx={12,5,29},sx={7,-14,30},fascia='p',d=600}
for _,q in ipairs{{-190,-26},{192,-12},{10,74}} do local X,Y=A.P(G(q[1],q[2])); A.raw(string.format('\\path[draw=accento,line width=1.7,line cap=round,dash pattern=on 0.1 off 8,opacity=0.9] (%.1f,%.1f) -- (%.1f,%.1f);',320+q[1]*0.2,350,X,Y)) end
local function recinto(u,v,z,r,sd,nf,cav) local x,y=G(u,v); A.isola(r,r,{fondo=r*0.8,seme=sd,x=x,y=y,z=z,n=20}); local q=r*0.72; local P={} for i=0,11 do local a=(i+0.5)*math.pi/6; P[#P+1]={x+q*math.cos(a),y+q*math.sin(a)} end
  for i,p in ipairs(P) do A.box(p[1]-1.6,p[2]-1.6,z,3.2,3.2,17,'e',{w=0.5}); local n=P[i%12+1]; if i~=2 then A.stroke3({{p[1],p[2],z+12},{n[1],n[2],z+12}},'linea',1.1) end end
  for i=1,nf do A.fuoco(x-q*0.5+(i-1)*17,y-q*0.55,z,0.8) end
  if cav then local a,b=G(4,4); A.cavallo{x=x+a,y=y+b,z=z,s=0.95,dir=cav,t=0.8} end A.box(x-2,y-2,z,4,4,34,'p',{t=1}) end
recinto(-190,10,0,82,2,2,-45); recinto(192,24,0,84,5,2,120); recinto(0,104,0,92,3,3,nil)
A.persona{x=104+20,y=104+4,s=1.1,dir='-x',veste='p',t=1.4,capo='corona',dx={12,5,40}}
A.flush(); A.fine()
