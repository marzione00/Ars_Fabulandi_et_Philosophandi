-- 640 690
local A=ars; A.cx,A.cy=320,540
local function G(u,v) return v+u/1.732, v-u/1.732 end
-- the white of the elephant: a pale light on the back, the head and the ear
local function bianco(o) local s,g=o.s,o.dir*math.pi/180; local h={math.cos(g),math.sin(g)}; local l={-h[2],h[1]}; if l[1]+l[2]<0 then l={h[2],-h[1]} end
  for i,q in ipairs{{-2,2,35,27,15.5,16.5,0.66,0.34},{-3,3,38,27,15.5,16.5,0.40,0.42},{29.5,0.5,43,11.5,10.5,12,0.62,0.38},{23,9.5,39.5,8.5,2.6,11,0.6,0.34}} do local a,b,c=0,0,(q[6]*s)^2
    for _,w in ipairs{{h[1]*q[4]*s,h[2]*q[4]*s},{l[1]*q[5]*s,l[2]*q[5]*s}} do local X,Y=(w[1]-w[2])*0.866,(w[1]+w[2])*0.5; a=a+X*X; b=b+X*Y; c=c+Y*Y end
    local m,n=(a+c)/2,math.sqrt(((a-c)/2)^2+b*b); local X,Y=A.P(o.x+s*(q[1]*h[1]+q[2]*l[1]),o.y+s*(q[1]*h[2]+q[2]*l[2]),(o.z or 0)+s*q[3])
    A.item((o.d or (o.x+o.y+(o.z or 0)+12*s))+0.01*i,string.format('\\path[fill=chiaro,opacity=%.2f,rotate around={%.1f:(%.1f,%.1f)}] (%.1f,%.1f) ellipse (%.1f and %.1f);',q[8],math.atan2(2*b,a-c)/2*180/math.pi,X,Y,X,Y,q[7]*math.sqrt(m+n),q[7]*math.sqrt(m-n))) end end
local function elefante(o) o.m='c'; o.t=1.7; local at=A.elefante(o); bianco(o); return at end
A.stelle(34,640,520)
-- the road of the heavens, and at the end a light with no one in it
A.raw('\\path[draw=accento,line width=2,line cap=round,dash pattern=on 0.1 off 8] (330,470) .. controls (420,440) and (520,410) .. (520,350) .. controls (510,290) and (150,330) .. (120,270) .. controls (90,210) and (420,270) .. (480,205) .. controls (530,140) and (420,120) .. (330,90);')
for i,r in ipairs{62,47,34,22} do A.raw(string.format('\\path[draw=accento,line width=0.9,opacity=%.2f] (318,76) circle (%d);',0.3+0.15*i,r)) end A.raw('\\path[fill=stella] (318,76) circle (12);')
A.luna(92,120,26,{fase=0.4}); A.sole(552,92,22)
local function isle(u,v,z,r,sd) local x,y=G(u,v); A.isola(r,r,{fondo=r*0.9,seme=sd,x=x,y=y,z=z,n=18}); return x,y,z end
A.isola(150,150,{fondo=70,seme=3,n=30})
local x,y=G(20,-22); elefante{x=x,y=y,s=1.95,dir=100}
x,y=G(-118,26); A.persona{x=x,y=y,s=2.2,dir=-45,veste='e',t=0.4,capo='crocchia',barba='p',dx={14,4,40},sx={12,-5,30},fascia='p'}
x,y=G(124,42); A.persona{x=x,y=y,s=2.2,dir=125,veste='p',t=1.3,capo='corona',dx={12,5,32},sx={13,-8,62},fascia='e'}
-- the heavens one above the other
local z
x,y,z=isle(196,0,196,56,1); do local p={} for i=0,13 do local a=i*math.pi/7; local q,r=G(38*math.cos(a)+4*math.sin(3*a),12+12*math.sin(a)); p[#p+1]={x+q,y+r} end A.acqua(p,{z=z+0.3,tinta='c3'}) end for i,p in ipairs{{-16,-14},{12,-18}} do local q,r=G(p[1],p[2]); A.vaso(x+q,y+r,z,1.1,{m='e',t=1,pieno='stella'}) end
x,y,z=isle(-196,0,268,56,2); A.monte(x-8,y-8,z,38,84,{neve=true,seme=2,n=7}); for i,p in ipairs{{30,-16},{-8,32}} do A.tornio(x+p[1],y+p[2],z,{{2,0},{2,6}},'e',{t=-1}); A.tornio(x+p[1],y+p[2],z,{{11,6},{0,36}},'c',{t=-0.6}) end
x,y,z=isle(150,0,352,56,4); A.albero(x-26,y-26,z,1.3,{}); A.persona{x=x+24,y=y-8,z=z,s=1,dir='+y',veste='e',t=0.6,capo='tiara',dx={7,5,56}}; A.persona{x=x-4,y=y+22,z=z,s=1,dir='+x',veste='c',t=0.5,capo='tiara',dx={10,6,40}}
x,y,z=isle(-88,0,402,42,6); A.bue{x=x,y=y,z=z,s=1.05,dir='+x',m='e',t=0.6}
A.flush(); A.fine()
