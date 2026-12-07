import 'dart:math' as math;
import 'dart:ui' as ui;
import 'package:flutter/material.dart';

Color _a(Color c,double o)=>c.withAlpha((o.clamp(0.0,1.0)*255).round());

@immutable
class GlossTheme {
 const GlossTheme({required this.name,required this.body,required this.edge,required this.rim,required this.glow,required this.accent,required this.accentSoft,required this.seekHi,required this.seekLo,required this.ringHi,required this.ringLo,required this.orbA,required this.orbB,required this.waveHi,required this.waveLo,required this.halo,required this.btnTop,required this.btnBottom,required this.subtitle});
 final String name;
 final List<Color> body;
 final Color edge,rim,glow;
 final Color accent,accentSoft,seekHi,seekLo,ringHi,ringLo,orbA,orbB,waveHi,waveLo,halo,btnTop,btnBottom,subtitle;
 static const indigo=GlossTheme(name:'Indigo',body:[Color(0xFF4036BC),Color(0xFF1E1A86),Color(0xFF100E58),Color(0xFF06052A)],edge:Color(0xFF7B6FF2),rim:Color(0xFFCFC8FF),glow:Color(0xFF5B4BFF),accent:Color(0xFF9C90FF),accentSoft:Color(0xFFB9AEFF),seekHi:Color(0xFFE9E5FF),seekLo:Color(0xFFC9C1FF),ringHi:Color(0xFFA394FF),ringLo:Color(0xFF5546E0),orbA:Color(0xFF3A33A8),orbB:Color(0xFF191660),waveHi:Color(0xFFD9D3FF),waveLo:Color(0xFF8C7DFF),halo:Color(0xFF8C7DFF),btnTop:Color(0xFF1A1A3A),btnBottom:Color(0xFF0E0E22),subtitle:Color(0xFF8C88B8));
 static const emerald=GlossTheme(name:'Emerald',body:[Color(0xFF1C7A62),Color(0xFF0F4F40),Color(0xFF08302A),Color(0xFF031412)],edge:Color(0xFF3FD6A4),rim:Color(0xFFD4FFEE),glow:Color(0xFF19C69A),accent:Color(0xFF5EE3B4),accentSoft:Color(0xFF9AF2D2),seekHi:Color(0xFFE4FFF4),seekLo:Color(0xFFB7F3DA),ringHi:Color(0xFF7BF0C8),ringLo:Color(0xFF1FA37E),orbA:Color(0xFF167A61),orbB:Color(0xFF073B30),waveHi:Color(0xFFD2FFEE),waveLo:Color(0xFF4FD3A6),halo:Color(0xFF4FD3A6),btnTop:Color(0xFF12302A),btnBottom:Color(0xFF08171A),subtitle:Color(0xFF7FA89B));
 static const cocoa=GlossTheme(name:'Cocoa',body:[Color(0xFF7A4A2C),Color(0xFF4A2A18),Color(0xFF2B170C),Color(0xFF120803)],edge:Color(0xFFD49A66),rim:Color(0xFFFFE2C4),glow:Color(0xFFC77B3F),accent:Color(0xFFF0B27A),accentSoft:Color(0xFFF8D2AA),seekHi:Color(0xFFFFF1E2),seekLo:Color(0xFFF3CFA6),ringHi:Color(0xFFF2B987),ringLo:Color(0xFFA5622F),orbA:Color(0xFF7A4624),orbB:Color(0xFF35190B),waveHi:Color(0xFFFFE6CC),waveLo:Color(0xFFE19A5C),halo:Color(0xFFE19A5C),btnTop:Color(0xFF2E1B10),btnBottom:Color(0xFF170C06),subtitle:Color(0xFFB09A86));
 static const all=[indigo,emerald,cocoa];
 static GlossTheme lerp(GlossTheme a,GlossTheme b,double t){Color l(Color x,Color y)=>Color.lerp(x,y,t)!;return GlossTheme(name:t<.5?a.name:b.name,body:[for(var i=0;i<4;i++)l(a.body[i],b.body[i])],edge:l(a.edge,b.edge),rim:l(a.rim,b.rim),glow:l(a.glow,b.glow),accent:l(a.accent,b.accent),accentSoft:l(a.accentSoft,b.accentSoft),seekHi:l(a.seekHi,b.seekHi),seekLo:l(a.seekLo,b.seekLo),ringHi:l(a.ringHi,b.ringHi),ringLo:l(a.ringLo,b.ringLo),orbA:l(a.orbA,b.orbA),orbB:l(a.orbB,b.orbB),waveHi:l(a.waveHi,b.waveHi),waveLo:l(a.waveLo,b.waveLo),halo:l(a.halo,b.halo),btnTop:l(a.btnTop,b.btnTop),btnBottom:l(a.btnBottom,b.btnBottom),subtitle:l(a.subtitle,b.subtitle));}
 int get _sig=>Object.hashAll([...body,edge,rim,glow,accent,accentSoft,seekHi,seekLo,ringHi,ringLo,orbA,orbB,waveHi,waveLo,halo,btnTop,btnBottom,subtitle]);
 @override bool operator==(Object other)=>other is GlossTheme&&other._sig==_sig;
 @override int get hashCode=>_sig;
}
class GlossThemeTween extends Tween<GlossTheme>{GlossThemeTween({super.begin,super.end});@override GlossTheme lerp(double t)=>GlossTheme.lerp(begin!,end!,t);}
class GlossScope extends InheritedWidget{
 const GlossScope({super.key,required this.theme,required super.child});
 final GlossTheme theme;
 static GlossTheme of(BuildContext context)=>context.dependOnInheritedWidgetOfExactType<GlossScope>()?.theme??GlossTheme.indigo;
 @override bool updateShouldNotify(GlossScope old)=>old.theme!=theme;
}

Path squirclePath(Rect r,List<double> radii,{double n=3.2,int steps=30}){
 final lim=math.min(r.width,r.height)/2;double rad(int i)=>radii[i].clamp(0.0,lim).toDouble();
 final tl=rad(0),tr=rad(1),br=rad(2),bl=rad(3);final path=Path();var first=true;
 void corner(double cx,double cy,double radius,double a0){for(var i=0;i<=steps;i++){final t=a0+i/steps*math.pi/2;final c=math.cos(t),s=math.sin(t);final x=cx+radius*c.sign*math.pow(c.abs(),2/n).toDouble();final y=cy+radius*s.sign*math.pow(s.abs(),2/n).toDouble();if(first){path.moveTo(x,y);first=false;}else{path.lineTo(x,y);}}}
 corner(r.right-tr,r.top+tr,tr,-math.pi/2);corner(r.right-br,r.bottom-br,br,0);corner(r.left+bl,r.bottom-bl,bl,math.pi/2);corner(r.left+tl,r.top+tl,tl,math.pi);return path..close();
}

class GlossyCard extends StatelessWidget{
 const GlossyCard({super.key,required this.child,this.theme,this.padding=EdgeInsets.zero,this.radii=const [60.0,68.0,72.0,72.0]});
 final Widget child;final GlossTheme? theme;final EdgeInsets padding;final List<double> radii;
 @override Widget build(BuildContext context){final t=theme??GlossScope.of(context);return Stack(clipBehavior:Clip.none,children:[Positioned.fill(child:RepaintBoundary(child:CustomPaint(painter:_GlossyPainter(t,radii)))),Padding(padding:padding,child:child)]);}
}
class _GlossyPainter extends CustomPainter{
 _GlossyPainter(this.t,this.radii);final GlossTheme t;final List<double> radii;
 Path _p(Rect r,double inset)=>squirclePath(r.deflate(inset),[for(final x in radii)math.max(0.0,x-inset)]);
 @override void paint(Canvas canvas,Size size){
  final rect=Offset.zero&size;final w=size.width,h=size.height;final body=_p(rect,0);const white=Colors.white;
  canvas.save();canvas.translate(0,-10);canvas.drawPath(_p(rect,10),Paint()..color=_a(t.glow,.40)..maskFilter=const MaskFilter.blur(BlurStyle.normal,24));canvas.restore();
  canvas.drawPath(body,Paint()..shader=ui.Gradient.linear(Offset.zero,Offset(w*.78,h*1.05),t.body,const [0,.32,.66,1]));
  canvas.save();canvas.clipPath(body,doAntiAlias:true);
  canvas.drawRect(rect,Paint()..shader=ui.Gradient.radial(Offset(w*.6,h*.62),w*.62,const [Color(0x66000000),Color(0x00000000)]));
  canvas.drawPath(body,Paint()..style=PaintingStyle.stroke..strokeWidth=28..maskFilter=const MaskFilter.blur(BlurStyle.normal,13)..shader=ui.Gradient.linear(Offset.zero,Offset(w,h),[_a(t.edge,.95),_a(t.edge,.52),_a(t.edge,.30)],const [0,.5,1]));
  canvas.drawPath(body,Paint()..style=PaintingStyle.stroke..strokeWidth=22..maskFilter=const MaskFilter.blur(BlurStyle.normal,16)..shader=ui.Gradient.linear(Offset(0,h*.2),Offset(w*.45,h),[_a(t.edge,0),_a(t.edge,.55),_a(t.edge,0)],const [0,.7,1]));
  canvas.save();canvas.clipPath(Path()..addOval(Rect.fromCenter(center:Offset(w*.42,-h*.30),width:w*.78*2,height:h*.62*2)));
  canvas.drawRect(rect,Paint()..shader=ui.Gradient.linear(Offset.zero,Offset(0,h*.34),[_a(white,.13),_a(white,.025)]));canvas.restore();
  canvas.drawRect(rect,Paint()..shader=ui.Gradient.radial(Offset(w*.28,-h*.05),w*.7,[_a(white,.20),_a(white,0)]));
  canvas.drawRect(rect,Paint()..shader=ui.Gradient.linear(Offset(0,h*.62),Offset(0,h),const [Color(0x00000000),Color(0x57000000)]));
  _grain(canvas,size);canvas.restore();
  canvas.save();canvas.clipPath(body,doAntiAlias:true);
  canvas.drawPath(body,Paint()..style=PaintingStyle.stroke..strokeWidth=3.2..shader=ui.Gradient.linear(Offset.zero,Offset(w,h),[_a(t.rim,.95),_a(t.rim,.55),_a(t.edge,.40),_a(t.edge,.55)],const [0,.30,.65,1]));
  canvas.drawPath(_p(rect,2.6),Paint()..style=PaintingStyle.stroke..strokeWidth=1.4..shader=ui.Gradient.linear(Offset(0,h),Offset(w,0),[_a(t.rim,.55),_a(t.rim,0),_a(t.rim,0)],const [0,.45,1]));
  canvas.drawPath(_p(rect,3.4),Paint()..style=PaintingStyle.stroke..strokeWidth=1..color=const Color(0x38000000));canvas.restore();
 }
 void _grain(Canvas canvas,Size size){final r=math.Random(5);final low=<Offset>[],mid=<Offset>[],high=<Offset>[];for(var i=0;i<2600;i++){final o=Offset(r.nextDouble()*size.width,r.nextDouble()*size.height);final k=r.nextDouble();(k<.34?low:k<.67?mid:high).add(o);}void draw(List<Offset> pts,double alpha)=>canvas.drawPoints(ui.PointMode.points,pts,Paint()..color=_a(Colors.white,alpha)..strokeWidth=1.4..strokeCap=StrokeCap.square);draw(low,.025);draw(mid,.045);draw(high,.06);}
 @override bool shouldRepaint(_GlossyPainter old)=>old.t!=t||old.radii!=radii;
}
