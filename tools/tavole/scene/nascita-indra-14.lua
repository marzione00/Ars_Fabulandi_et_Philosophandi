-- 640 530
local A=ars; local f=string.format; local cos,sin,pi=math.cos,math.sin,math.pi; A.cx,A.cy=320,338
A.stanza(162,{alto=150,n=7,porta={'y',70,74,122,tinta='c1'},finestra={'x',-76,46,58,62}})
-- the night in the door and in the window
for i,q in ipairs{{52,58,0},{84,76,1},{66,96,0},{92,104,0},{58,30,0},{80,40,0}} do local X,Y=A.P(-162,q[1],q[2]); A.item(-8.7e5,f(q[3]==1 and '\\path[fill=stella] (%.1f,%.1f) circle (2.6);' or '\\path[fill=ciano] (%.1f,%.1f) circle (1.4);',X,Y)) end
do local X,Y=A.P(-76,-162,92); A.item(-8.7e5,f('\\path[fill=c5] (%.1f,%.1f) ellipse (9 and 11);\\path[fill=c1] (%.1f,%.1f) ellipse (8 and 10);',X,Y,X-5,Y-1)) end
A.item(-8.6e5,A.pezzo({{-162,35,0.4},{-162,105,0.4},{-70,122,0.4},{-70,20,0.4}},'c4',false,nil,0.28))
-- the carpet
for _,c in ipairs{{104,'e1'},{94,'e2'},{62,'e1'}} do local r=c[1]; A.item(-8.5e5+1/r,A.pezzo({{-r,-r,0.5},{r,-r,0.5},{r,r,0.5},{-r,r,0.5}},c[2],'e4',1)) end
A.lampada(-138,-66,0,2.3); for k=1,3 do local X,Y=A.P(-138,-66,84); A.item(-300,f('\\path[fill=accento,opacity=0.07] (%.1f,%.1f) circle (%d);',X,Y,20+20*k)) end
-- the couch under the window
A.box(-30,-150,0,120,46,22,'e',{dz=-400}); A.box(-34,-158,0,128,10,58,'e',{dz=-420}); A.uovo(-8,-128,27,20,17,8,'c',{t=0.6,d=-250}); A.uovo(66,-128,27,20,17,8,'c',{t=0.2,d=-249})
-- Śacī between the two
A.persona{x=-14,y=-14,s=2.75,dir=45,veste='e',t=1.2,capo='tiara',oro='c',chioma='e',tc=-2,fascia='c',dx={8,15,37},sx={8,-15,37},d=40}
-- two equal figures: one wears the crown, the other a turban
local i=A.persona{x=-60,y=84,s=2.6,dir=-45,veste='c',t=0.9,capo='corona',fascia='e',dx={17,3,43},sx={6,-4,24},d=60}
local k=A.persona{x=84,y=-60,s=2.6,dir=135,veste='c',t=0.9,capo='turbante',chioma='e',tc=1.2,fascia='e',dx={6,6,56},sx={6,-4,24},d=60}
A.foglia(k(-6,1,58),k(-12,3,34),7,'e4',{piega=-4,d=61,nervo='linea'}); A.foglia(k(-6,2,58),k(-9,5,38),5,'e5',{piega=-3,d=61.1})
for _,l in ipairs{{-4,61},{0,63},{4,64}} do local a,b=k(l[1]-2,5,l[2]-5),k(l[1]+3,4,l[2]-1); local X,Y=A.P(a[1],a[2],a[3]); local U,V=A.P(b[1],b[2],b[3]); A.item(62,f('\\path[draw=e2,line width=0.9] (%.1f,%.1f) .. controls (%.1f,%.1f) .. (%.1f,%.1f);',X,Y,(X+U)/2-2,(Y+V)/2-5,U,V)) end
A.flush(); A.fine()
