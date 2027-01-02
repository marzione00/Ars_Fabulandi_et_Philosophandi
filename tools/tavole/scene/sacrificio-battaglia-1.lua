-- 640 612
local A=ars; local pi,cos,sin,sqrt=math.pi,math.cos,math.sin,math.sqrt; A.cx,A.cy=320,400
A.stelle(70,640,560)
-- the earth as far as the ocean, left below
do local X,Y=500,548; A.raw(string.format('\\path[fill=c2,draw=ciano,line width=1] (%d,%d) ellipse (112 and 46); \\path[draw=c5,line width=0.8,opacity=0.5] (%d,%d) ellipse (100 and 39) (%d,%d) ellipse (88 and 33);',X,Y,X,Y,X,Y)); A.raw(string.format('\\path[fill=p4,draw=linea,line width=0.9] (%d,%d) .. controls +(10,-22) and +(-20,-8) .. +(50,-20) .. controls +(20,-4) and +(6,-14) .. +(104,4) .. controls +(-6,16) and +(20,4) .. +(64,18) .. controls +(-20,8) and +(-4,14) .. +(0,0);',X-54,Y+2)); A.raw(string.format('\\path[fill=p5,draw=linea,line width=0.7,line join=round] (%d,%d) -- +(9,-16) -- +(18,0) -- cycle +(14,0) -- +(25,-22) -- +(36,0) -- cycle;',X-16,Y+2)) end
-- the shining chariot that goes on ascending
local CX,CY=416,212
for k=1,4 do A.raw(string.format('\\path[draw=accento,line width=1,opacity=%.2f] (%d,%d) circle (%d);',0.75-0.14*k,CX,CY-26,92+13*k)) end
A.raw(string.format('\\path[fill=e1,opacity=0.45] (%d,%d) circle (92); \\path[draw=accento,line width=1] (%d,%d) circle (92);',CX,CY-26,CX,CY-26)); do local r='' for i=0,35 do local a=i*pi/18; local r0,r1=99,(i%2==0) and 150 or 124; r=r..string.format('(%.1f,%.1f) -- (%.1f,%.1f) ',CX+r0*cos(a),CY-26+r0*sin(a),CX+r1*cos(a),CY-26+r1*sin(a)) end A.raw('\\path[draw=accento,line width=1.3,line cap=round,opacity=0.75] '..r..';') end
for i,o in ipairs{-12,12} do A.raw(string.format('\\path[draw=e5,line width=2,line cap=round,opacity=0.85] (%.1f,%.1f) .. controls (%.1f,%.1f) and (%.1f,%.1f) .. (%.1f,%.1f);',498+o*0.5,530+o*0.3,452+o,466+o,352+o*1.2,352+o,CX-26+o*1.7,CY+52+o*0.9)) end
A.raw(string.format('\\begin{scope}[rotate around={-12:(%d,%d)}]',CX,CY))
do local x,y=(CX-320)/1.732,-(CX-320)/1.732; local z=A.cy-CY; local s=1.75
  A.carro(x-4,y+30,z-36,s,'-y'); for _,k in ipairs{-15,13} do A.cavallo{x=x-4+k,y=y-70,z=z-24,s=1.6,dir='-y',corsa=true,m='c',t=k>0 and 1 or 0.3,d=k>0 and 60 or 50} end
  local at=A.persona{x=x-4,y=y+32,z=z-9,s=1.85,dir=-70,veste='c',t=0.9,capo='capelli',dx={14,5,40},sx={12,-5,38},fascia='e',d=x+y+z+8} ; A.item(-1e6,'') end
A.flush(); A.raw('\\end{scope}')
-- the two kings who look up
A.nube(-82,90,24,3.3,{t=-0.6})
A.trono(-132,126,24,1.8,'+x'); A.trono(-64,66,24,1.8,'+x')
A.persona{x=-125,y=126,z=45,s=2.0,dir=-10,veste='c',t=0.5,capo='corona',posa='seduto',dx={13,6,33},sx={12,-5,29},fascia='e',d=130}
A.persona{x=-57,y=66,z=45,s=2.2,dir=-28,veste='e',t=0.6,capo='corona',posa='seduto',dx={12,6,29},sx={14,-3,60},fascia='c',d=230}
A.flush(); A.fine()
