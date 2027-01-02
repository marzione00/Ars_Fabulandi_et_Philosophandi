-- 640 620
local A=ars; A.cx,A.cy=320,470; local pi,cos,sin=math.pi,math.cos,math.sin; local f=string.format
local function G(X,Y,z) local a,b=(X-A.cx)/0.8660254,(Y-A.cy+(z or 0))*2; return (a+b)/2,(b-a)/2 end
-- dawn: the sun behind the bird
A.stelle(14,640,120); A.disco(398,188,152,{op=0.18,tinta='e3',line='accento'}); for k=1,2 do A.raw(f('\\path[draw=accento,line width=0.9,opacity=%.2f] (398,188) circle (%d);',0.7-0.2*k,152+15*k)) end
for i=0,35 do local a=i*pi/18; A.raw(f('\\path[draw=accento,line width=1.1,line cap=round,opacity=0.55] (%.1f,%.1f) -- (%.1f,%.1f);',398+112*cos(a),188+112*sin(a),398+(i%2==0 and 140 or 128)*cos(a),188+(i%2==0 and 140 or 128)*sin(a))) end
A.isola(190,160,{fondo=60,seme=9,x=-6,y=6})
for _,t in ipairs{{70,420,1.5},{128,396,1.7},{560,420,1.6},{500,398,1.5}} do local x,y=G(t[1],t[2]); A.cedro(x,y,0,t[3],{t=-1.1}) end
A.prato(170,150,36,{no={{60,60,110}}})
-- the branch comes in from the side, close to the eye, and the bird on it is larger than the boys
A.item(500,'') 
A.nastro({{700,300},{600,296},{470,306},{330,322},{226,300},{150,312}},function(u) return 15-11.5*u end,'e',{t=-1.0,d=900})
A.nastro({{470,306},{420,350},{372,366}},function(u) return 5-3.6*u end,'e',{t=-1.0,d=899}); A.nastro({{250,304},{206,270},{180,262}},function(u) return 4-2.8*u end,'e',{t=-1.0,d=899})
local function fg(X,Y,X2,Y2,w,t) local a,b=(X-A.cx)/0.8660254,(Y-A.cy)*2; local c,d=(X2-A.cx)/0.8660254,(Y2-A.cy)*2; A.foglia({(a+b)/2,(b-a)/2,0},{(c+d)/2,(d-c)/2,0},w,t,{nervo='c5',d=905}) end
fg(372,366,338,394,9,'c3'); fg(380,362,392,402,9,'c2'); fg(180,262,142,250,9,'c3'); fg(186,264,176,224,9,'c2'); fg(150,312,112,330,10,'c3'); fg(160,310,120,296,9,'c2'); fg(560,300,548,346,10,'c2'); fg(590,298,606,344,10,'c3'); fg(530,300,514,262,9,'c3')
local bx,by=G(398,306); A.uccello{x=bx,y=by,s=8.2,dir='+y',cresta=true,t=1.8,d=950}
-- the boys below ask to be taught
for _,r in ipairs{{150,500,2.0,-95,'c',0.6},{228,540,2.2,-85,'e',0.3},{330,548,2.2,-120,'c',0.3},{440,520,2.1,-150,'e',0.6}} do local x,y=G(r[1],r[2]); A.persona{x=x,y=y,s=r[3],dir=r[4],veste=r[5],t=r[6],capo='crocchia',posa='ginocchio',dx={10,5,42},sx={10,-4,42}} end
A.flush(); A.fine()
