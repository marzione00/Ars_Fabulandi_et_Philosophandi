-- 640 640
local A=ars; local pi,cos,sin=math.pi,math.cos,math.sin; A.cx,A.cy=320,420
A.sole(326,150,40); A.nuvola(96,120,0.9); A.nuvola(560,92,0.8)
A.isola(198,198,{fondo=90,seme=11})
-- the mountain split in two
A.monte(-128,-60,0,104,262,{seme=4,n=10,neve=true,d=-300}); A.monte(-60,-128,0,104,250,{seme=6,n=10,neve=true,d=-300})
A.monte(-168,20,0,46,84,{seme=3,n=8,d=-250}); A.monte(24,-168,0,46,92,{seme=9,n=8,d=-250})
-- the water that comes down through the cleft and opens upon the plain
local function riva(t) local c=-120+300*t; local w=7+46*t^1.3; return c,w end
local a,b={}, {} for i=0,30 do local t=i/30; local c,w=riva(t); local z=(t<0.28) and (1-t/0.28)*126 or 0.4; local o=10*sin(t*9); a[#a+1]={c-w+o,c+w-o,z}; b[#b+1]={c+w+o,c-w-o,z} end
local p={} for _,q in ipairs(a) do p[#p+1]=q end for i=#b,1,-1 do p[#p+1]=b[i] end A.item(-240,A.pezzo(p,'c3','c5',1.1))
for k=1,4 do local m={} for i=0,30 do local s=k/5; m[#m+1]={a[i+1][1]*s+b[i+1][1]*(1-s),a[i+1][2]*s+b[i+1][2]*(1-s),a[i+1][3]} end A.item(-239,'\\path[draw=c5,line width=1,opacity=0.75] '..A.tikzpath(m)..';') end
-- it falls from the edge of the ground
local e1,e2=a[#a],b[#b]; A.prato(184,184,44,{no={{60,60,86},{120,120,90},{-60,-60,90},{0,0,60}}})
-- the serpent, thrown across the bed of the torrent
A.serpente({{-84,110,8},{-56,86,10},{-36,112,10},{-8,84,11},{6,54,13},{34,38,14},{46,6,14},{78,-4,13},{92,-36,11},{128,-44,9}},{w=14,m='c',t=-0.6,d=150,pezzi=9})
A.item(210,'\\path[draw=c5,line width=1.6,line cap=round,opacity=0.95] '..(function() local s='' for _,q in ipairs{{2,60},{22,48},{40,28},{50,8}} do local X,Y=A.P(q[1]+12,q[2]+12,4); s=s..string.format('(%.1f,%.1f) .. controls (%.1f,%.1f) and (%.1f,%.1f) .. (%.1f,%.1f) ',X-12,Y-2,X-5,Y-9,X+5,Y+4,X+13,Y-4) end return s end)()..';')
-- cows that run like the rivers, or rivers like cows
for i,q in ipairs{{96,140,0.95,'e'},{146,104,0.95,'p'},{150,156,0.9,'c'}} do A.bue{x=q[1],y=q[2],z=6,s=q[3],dir=45,m=q[4],t=0.8,d=330+i} end
-- Indra on the spur of the rock, small against what he has done
A.sasso(-22,150,0,24); A.persona{x=-22,y=150,z=20,s=1.75,dir='-y',veste='e',t=0.5,capo='corona',dx={8,5,60},sx={10,-6,30},fascia='c',d=300}
A.folgore({-16,142,122},{-6,130,150},2.6,310)
A.flush(); A.fine()
