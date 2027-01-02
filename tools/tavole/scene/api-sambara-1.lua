-- 640 532
local A=ars; local pi,cos,sin=math.pi,math.cos,math.sin; A.cx,A.cy=320,340
A.stelle(30,640,170); A.luna(84,66,24,{fase=0.4})
-- the mountains behind the hall
for _,m in ipairs{{128,128,96},{222,92,110},{420,86,110},{514,122,96},{318,40,120}} do A.raw(string.format('\\path[fill=p2,draw=linea,line width=0.9,line join=round] (%d,340) -- (%d,%d) -- (%d,340) -- cycle; \\path[fill=p3] (%d,%d) -- (%d,340) -- (%d,340) -- (%d,%d) -- cycle; \\path[fill=c3] (%d,%d) -- (%.1f,%d) -- (%.1f,%d) -- (%.1f,%d) -- (%.1f,%d) -- cycle;',m[1]-m[3],m[1],m[2],m[1]+m[3],m[1],m[2],m[1]+m[3],m[1]-10,m[1]-14,m[2]+70,m[1],m[2],m[1]-m[3]*0.13,m[2]+30,m[1]-3,m[2]+22,m[1]+5,m[2]+32,m[1]+m[3]*0.13,m[2]+28)) end
A.sala(168,{colonne=4,alto=100})
A.trono(-100,-26,0,2.1,'+x')
A.persona{x=-94,y=-26,z=25,s=2.4,dir='+x',veste='e',t=0.4,capo='corona',posa='seduto',dx={13,5,32},sx={12,-5,29},fascia='c',d=40}
-- asuras stronger than he
for _,g in ipairs{{-36,-126,'c',70,'e'},{34,-132,'c',80,'e'},{-76,108,'p',-10,'c'}} do local at=A.persona{x=g[1],y=g[2],s=2.0,dir=g[4],veste=g[3],t=g[3]=='p' and 0.9 or -0.2,capo='turbante',chioma=g[5],largo=1.3,dx={8,9,26}}; A.nastro({at(10,10,1),at(9,10,30),at(8,10,46)},function(u) return 1.8+9*math.max(0,u-0.55) end,'e',{t=-0.6,curva=false}) end
-- the ragged ascetic: tangled hair, dust
local at=A.persona{x=84,y=26,s=2.25,dir=186,veste='p',t=1.6,capo='crocchia',dx={13,5,38},sx={11,-5,36},d=200}
for i=0,8 do local a=i*2.3; local p,q,r=at(-1+2*cos(a),2*sin(a),57+i%3),at(-3+7*cos(a),7*sin(a),60+(i%4)*2),at(-3+9.5*cos(a+0.5),9*sin(a+0.5),55+(i%3)*4); A.nastro({p,q,r},function(u) return 2.6-2*u end,'e',{t=-1.4,d=201+i*0.1}) end
A.nastro({at(5,11,0),at(4,10,30),at(6,10,62)},1.9,'e',{t=-0.3,d=199}); A.vaso(at(3,15,0)[1],at(3,15,0)[2],0,0.9,{m='e'})
for i=0,20 do local a=i*2.4; local r=34+9*(i%4); local X,Y=A.P(84+r*cos(a),26+r*sin(a),4+(i%5)*5); A.item(a<3 and 90 or 300,string.format('\\path[fill=p5,draw=linea,line width=0.4,opacity=0.75] (%.1f,%.1f) circle (%.1f);',X,Y,2+(i%3)*1.3)) end
A.flush(); A.fine()
