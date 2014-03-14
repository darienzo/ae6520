C:
cd C:\Program Files\FlightGear

SET FG_ROOT=C:\Program Files\FlightGear\\data
.\\bin\\win32\\fgfs --aircraft=myproject --fdm=null --native-fdm=socket,in,30,192.168.1.2,5502,udp --native-ctrls=socket,out,30,192.168.1.2,5505,udp --fog-fastest --disable-clouds --start-date-lat=2004:06:01:09:00:00 --disable-sound --in-air --enable-freeze --airport=KSFO --runway=10L --altitude=7224 --heading=113 --offset-distance=4.72 --offset-azimuth=0
