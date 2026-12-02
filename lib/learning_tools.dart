import 'dart:math' as math;
// Keep compatibility with the current Flutter Material entrypoint while the SDK migration settles.
// ignore_for_file: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';

const Color taleemiNavy = Color(0xFF17324D);
const Color taleemiTeal = Color(0xFF21A99A);

class TaleemiVoice {
  static final FlutterTts _tts = FlutterTts();
  static Future<void> speak(String text) async {
    await _tts.setLanguage('ar');
    await _tts.setSpeechRate(0.38);
    await _tts.setPitch(1.05);
    await _tts.speak(text);
  }
  static Future<void> stop() => _tts.stop();
}

class LearningBuddy extends StatefulWidget {
  const LearningBuddy({super.key});
  @override State<LearningBuddy> createState() => _LearningBuddyState();
}
class _LearningBuddyState extends State<LearningBuddy> with SingleTickerProviderStateMixin {
  late final AnimationController controller = AnimationController(vsync: this, duration: const Duration(milliseconds: 1300))..repeat(reverse: true);
  @override void dispose() { controller.dispose(); super.dispose(); }
  @override Widget build(BuildContext context) => AnimatedBuilder(
    animation: controller,
    builder: (_, child) => Transform.translate(offset: Offset(0, -5 * math.sin(controller.value * math.pi)), child: child),
    child: const CircleAvatar(radius: 42, backgroundColor: Color(0xFFFFE6B5), child: Text('🦉', style: TextStyle(fontSize: 48))),
  );
}

class DrawingPracticePage extends StatefulWidget {
  const DrawingPracticePage({super.key});
  @override State<DrawingPracticePage> createState() => _DrawingPracticePageState();
}
class _DrawingPracticePageState extends State<DrawingPracticePage> {
  final List<Offset?> points = [];
  @override Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('ارسم واكتب بالقلم'), actions: [
      IconButton(tooltip: 'مسح الرسم', onPressed: () => setState(points.clear), icon: const Icon(Icons.delete_outline)),
    ]),
    body: Column(children: [
      const Padding(padding: EdgeInsets.all(16), child: Text('تدرّب على رسم الحروف والأرقام بإصبعك ✏️', style: TextStyle(fontSize: 18, color: taleemiNavy))),
      Expanded(child: Container(
        margin: const EdgeInsets.all(14), decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(22), border: Border.all(color: taleemiTeal, width: 2)),
        child: GestureDetector(
          onPanUpdate: (d) { setState(() => points.add(d.localPosition)); },
          onPanEnd: (_) => setState(() => points.add(null)),
          child: CustomPaint(painter: _DrawingPainter(points), size: Size.infinite),
        ),
      )),
      Padding(padding: const EdgeInsets.all(16), child: FilledButton.icon(onPressed: () => setState(points.clear), icon: const Icon(Icons.refresh), label: const Text('ابدأ من جديد'))),
    ]),
  );
}
class _DrawingPainter extends CustomPainter {
  final List<Offset?> points;
  _DrawingPainter(this.points);
  @override void paint(Canvas canvas, Size size) {
    final grid = Paint()..color = const Color(0xFFE8EEF2)..strokeWidth = 1;
    for (double y = 50; y < size.height; y += 50) { canvas.drawLine(Offset(0,y), Offset(size.width,y), grid); }
    final pen = Paint()..color = taleemiTeal..strokeWidth = 7..strokeCap = StrokeCap.round;
    for (int i=0; i<points.length-1; i++) { if (points[i] != null && points[i+1] != null) { canvas.drawLine(points[i]!, points[i+1]!, pen); } }
  }
  @override bool shouldRepaint(covariant _DrawingPainter old) => old.points != points;
}

class ListeningGamePage extends StatefulWidget {
  const ListeningGamePage({super.key});
  @override State<ListeningGamePage> createState() => _ListeningGamePageState();
}
class _ListeningGamePageState extends State<ListeningGamePage> {
  final items = const [
    ('أَسَد','أ', ['أ','ب','ت'], 0),
    ('بَطَّة','ب', ['ث','ب','ج'], 1),
    ('تُفَّاحَة','ت', ['ت','أ','د'], 0),
    ('ثَعْلَب','ث', ['س','ث','ن'], 1),
  ];
  int index=0, score=0;
  bool? correct;
  @override void initState(){super.initState(); _say();}
  Future<void> _say() => TaleemiVoice.speak(items[index].$1);
  void _answer(int choice) {
    if (correct != null) { return; }
    final ok=choice==items[index].$4;
    setState(() { correct=ok; if (ok) { score++; } });
    TaleemiVoice.speak(ok ? 'أحسنت، إجابة صحيحة' : 'حاول مرة أخرى');
  }
  void _next() { if (index == items.length-1) { Navigator.pop(context); return; } setState((){index++;correct=null;}); _say(); }
  @override void dispose(){TaleemiVoice.stop();super.dispose();}
  @override Widget build(BuildContext context) => Scaffold(appBar: AppBar(title: const Text('استمع واختر')),
    body: Padding(padding: const EdgeInsets.all(22), child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
      const LearningBuddy(), const SizedBox(height: 20),
      Text('السؤال ${index+1} من ${items.length}', style: const TextStyle(color: taleemiNavy)),
      const SizedBox(height: 12), const Text('استمع إلى الكلمة ثم اختر الحرف الأول', textAlign: TextAlign.center, style: TextStyle(fontSize: 21, fontWeight: FontWeight.bold)),
      const SizedBox(height: 18), FilledButton.icon(onPressed:_say, icon: const Icon(Icons.volume_up), label: const Text('استمع مرة أخرى')),
      const SizedBox(height: 20), Wrap(spacing:12, children: List.generate(items[index].$3.length,(i)=>OutlinedButton(
        onPressed:()=>_answer(i), child: Padding(padding: const EdgeInsets.all(10), child: Text(items[index].$3[i],style: const TextStyle(fontSize:30))),
      ))),
      if(correct!=null) ...[const SizedBox(height:14), Text(correct!?'أحسنت! ⭐':'مو مشكلة، حاول في المرة القادمة', style: const TextStyle(fontSize:18))],
      const SizedBox(height:18), Text('إجابات صحيحة: $score', style: const TextStyle(fontWeight: FontWeight.bold)),
      if(correct==true) FilledButton(onPressed:_next, child: Text(index==items.length-1?'إنهاء':'التالي')),
    ])));
}

class UnitExamPage extends StatefulWidget {
  const UnitExamPage({super.key});
  @override State<UnitExamPage> createState()=>_UnitExamPageState();
}
class _UnitExamPageState extends State<UnitExamPage> {
  final qs = const [
    ('ما الحرف الذي تبدأ به كلمة أسد؟',['أ','ب','ت'],0),
    ('كم يساوي ٢ + ١؟',['٢','٣','٤'],1),
    ('أي جزء يمتص الماء للنبات؟',['الورقة','الجذر','الزهرة'],1),
    ('ما الحرف الأول من كلمة بطة؟',['ت','ب','ث'],1),
    ('كم عدد أصابع اليد الواحدة؟',['٤','٥','٦'],1),
  ];
  final Map<int,int> answers={};
  @override Widget build(BuildContext context) {
    final finished=answers.length==qs.length;
    final score=List.generate(qs.length,(i)=>answers[i]==qs[i].$3).where((x)=>x).length;
    return Scaffold(appBar:AppBar(title:const Text('اختبار نهاية الوحدة')),body:ListView(padding:const EdgeInsets.all(18),children:[
      const Text('اختبر ما تعلمته في هذه الوحدة',style:TextStyle(fontSize:21,fontWeight:FontWeight.bold,color:taleemiNavy)),
      const SizedBox(height:14),
      ...List.generate(qs.length,(i)=>Card(color:Colors.white,elevation:0,child:Padding(padding:const EdgeInsets.all(12),child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[
        Text('${i+1}. ${qs[i].$1}',style:const TextStyle(fontWeight:FontWeight.bold)),
        Wrap(children:List.generate(qs[i].$2.length,(j)=>Padding(padding:const EdgeInsets.only(left:6),child:ChoiceChip(label:Text(qs[i].$2[j]),selected:answers[i]==j,onSelected:finished?null:(_)=>setState(()=>answers[i]=j))))),
      ])))),
      if(finished) Center(child:Text('نتيجتك: $score من ${qs.length}',style:const TextStyle(fontSize:22,fontWeight:FontWeight.bold,color:taleemiTeal))),
    ]));
  }
}

class OfflineReportPage extends StatelessWidget {
  final Set<String> completed;
  const OfflineReportPage({super.key, required this.completed});
  @override Widget build(BuildContext context) {
    const subjects = ['اللغة العربية','الرياضيات','العلوم والحياة','اللغة الإنجليزية','القرآن الكريم والتربية الإسلامية'];
    final total=completed.length;
    return Scaffold(appBar:AppBar(title:const Text('تقرير تقدم الطفل')),body:ListView(padding:const EdgeInsets.all(20),children:[
      const LearningBuddy(),
      const SizedBox(height:16),
      Text('الدروس المنجزة: $total',style:const TextStyle(fontSize:22,fontWeight:FontWeight.bold,color:taleemiNavy)),
      const SizedBox(height:12),
      ...subjects.map((s) {
        final count=completed.where((x)=>x.startsWith('$s|')).length;
        return Card(color:Colors.white,elevation:0,child:ListTile(title:Text(s),subtitle:Text('$count درس مكتمل')));
      }),
      const SizedBox(height:12),
      const Text('تُحفظ بيانات التقدم على هذا الجهاز، ويمكن مراجعتها دون اتصال بالإنترنت.',style:TextStyle(color:Colors.black54)),
    ]));
  }
}

class CurriculumNote {
  static const note = 'المحتوى الحالي يعمل محلياً. لإثبات مطابقته للمنهج العراقي الرسمي كاملاً، يجب إدخال الكتب المعتمدة للعام الدراسي الحالي ومراجعة وحداتها درساً بدرس.';
}
