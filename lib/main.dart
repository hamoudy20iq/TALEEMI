// The current Flutter SDK marks the legacy Material entrypoint as deprecated.
// Keep the compatibility import until the SDK migration is complete.
// ignore_for_file: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'learning_tools.dart';
import 'curriculum.dart';

const navy = Color(0xFF17324D);
const teal = Color(0xFF21A99A);
const cream = Color(0xFFFFFAF0);
const coral = Color(0xFFFF806B);
const gold = Color(0xFFFFC857);

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const TaleemiApp());
}

class TaleemiApp extends StatelessWidget {
  const TaleemiApp({super.key});
  @override
  Widget build(BuildContext context) => MaterialApp(
    debugShowCheckedModeBanner: false,
    title: 'تعليمي',
    locale: const Locale('ar'),
    supportedLocales: const [Locale('ar'), Locale('en')],
    localizationsDelegates: GlobalMaterialLocalizations.delegates,
    theme: ThemeData(
      useMaterial3: true, scaffoldBackgroundColor: cream,
      colorScheme: ColorScheme.fromSeed(seedColor: teal, primary: teal, secondary: coral),
      fontFamily: 'Arial',
      appBarTheme: const AppBarTheme(backgroundColor: cream, foregroundColor: navy, elevation: 0),
    ),
    home: const LearningShell(),
  );
}

class Subject {
  final String title, subtitle, emoji;
  final Color color;
  final List<Lesson> lessons;
  const Subject(this.title, this.subtitle, this.emoji, this.color, this.lessons);
}
class Lesson {
  final String title, description, question;
  final List<String> answers;
  final int correct;
  final String emoji;
  const Lesson(this.title, this.description, this.question, this.answers, this.correct, this.emoji);
}

final subjects = <Subject>[
  Subject('اللغة العربية','نتعرف على الحروف والكلمات','🔤',const Color(0xFFE8F4FF),[
    Lesson('حرف الألف','أَ مثل أسد 🦁','أي كلمة تبدأ بحرف الألف؟',['أسد','بيت','تفاح'],0,'ا'),
    Lesson('حرف الباء','بَ مثل بطة 🦆','اختر الحرف الصحيح لكلمة بطة',['ت','ب','أ'],1,'ب'),
    Lesson('حرف التاء','تَ مثل تفاحة 🍎','بأي حرف تبدأ تفاحة؟',['ب','ث','ت'],2,'ت'),
    Lesson('حرف الثاء','ثَ مثل ثعلب 🦊','اختر حرف ثعلب',['ث','ت','ب'],0,'ث'),
  ]),
  Subject('الرياضيات','نعدّ ونجمع ونطرح','🔢',const Color(0xFFFFF0E8),[
    Lesson('الأرقام من ١ إلى ٥','هيا نتعلم العد','كم عدد النجوم؟ ⭐⭐⭐',['٢','٣','٤'],1,'🔢'),
    Lesson('الجمع','٢ + ١ = ؟','إذا معك تفاحتان وأخذت واحدة، كم أصبح لديك؟',['٢','٣','٤'],1,'➕'),
    Lesson('الطرح','٣ - ١ = ؟','كان لديك ٣ بالونات وطار واحد، كم بقي؟',['١','٢','٣'],1,'➖'),
  ]),
  Subject('العلوم والحياة','نكتشف العالم حولنا','🌱',const Color(0xFFE8F7EA),[
    Lesson('أجزاء النبات','للنبات جذر وساق وأوراق','أي جزء يمتص الماء من التربة؟',['الزهرة','الجذر','الورقة'],1,'🌱'),
    Lesson('الحيوانات','لكل حيوان بيته','أين يعيش السمك؟',['في الماء','في الصحراء','في الشجرة'],0,'🐠'),
  ]),
  Subject('اللغة الإنجليزية','نتعلم كلمات إنجليزية سهلة','🇬🇧',const Color(0xFFF1EBFF),[
    Lesson('حرف A','A is for Apple 🍎','أي كلمة تبدأ بحرف A؟',['Ball','Apple','Cat'],1,'A'),
    Lesson('حرف B','B is for Ball ⚽','ما معنى Ball؟',['كرة','تفاحة','قطة'],0,'B'),
    Lesson('حرف C','C is for Cat 🐱','ما معنى Cat؟',['كلب','كتاب','قطة'],2,'C'),
  ]),
];

class LearningShell extends StatefulWidget {
  const LearningShell({super.key});
  @override State<LearningShell> createState()=>_LearningShellState();
}
class _LearningShellState extends State<LearningShell> {
  int tab=0, stars=0, completed=0;
  String childName='صديقي';
  Set<String> done={};
  @override void initState(){super.initState(); _load();}
  Future<void> _load() async {
    final p=await SharedPreferences.getInstance();
    if (!mounted) { return; }
    setState(() {
      childName=p.getString('childName')??'صديقي';
      stars=p.getInt('stars')??0;
      done=(p.getStringList('done')??[]).toSet();
      completed=done.length;
    });
  }
  Future<void> saveProgress(String id) async {
    if (done.contains(id)) { return; }
    final p=await SharedPreferences.getInstance();
    setState(() {done.add(id);stars+=3;completed=done.length;});
    await p.setStringList('done',done.toList());
    await p.setInt('stars',stars);
  }
  Future<void> editName() async {
    final c=TextEditingController(text:childName=='صديقي'?'':childName);
    final value=await showDialog<String>(context:context,builder:(ctx)=>AlertDialog(
      title:const Text('ما اسم البطل؟',textDirection:TextDirection.rtl),
      content:TextField(controller:c,textDirection:TextDirection.rtl,decoration:const InputDecoration(hintText:'اكتب اسمك')),
      actions:[TextButton(onPressed:()=>Navigator.pop(ctx),child:const Text('إلغاء')),FilledButton(onPressed:()=>Navigator.pop(ctx,c.text.trim()),child:const Text('حفظ'))],
    ));
    if(value!=null&&value.isNotEmpty){setState(()=>childName=value);final p=await SharedPreferences.getInstance();await p.setString('childName',value);}
  }
  @override Widget build(BuildContext context){
    final pages=[
      HomePage(name:childName,stars:stars,completed:completed,onEdit:editName,onStart:()=>setState(()=>tab=1),onLesson:(s,l)=>openLesson(s,l)),
      SubjectsPage(onLesson:(s,l)=>openLesson(s,l),done:done),
      AchievementsPage(stars:stars,completed:completed,total:subjects.fold<int>(0,(a,s)=>a+s.lessons.length)),
      ParentPage(name:childName,stars:stars,completed:completed,done:done,onEdit:editName,onReset:resetProgress),
    ];
    return Directionality(textDirection:TextDirection.rtl,child:Scaffold(
      body:SafeArea(child:IndexedStack(index:tab,children:pages)),
      bottomNavigationBar:NavigationBar(selectedIndex:tab,onDestinationSelected:(v)=>setState(()=>tab=v),
        backgroundColor:Colors.white,destinations:const [
          NavigationDestination(icon:Icon(Icons.home_rounded),label:'الرئيسية'),
          NavigationDestination(icon:Icon(Icons.menu_book_rounded),label:'المواد'),
          NavigationDestination(icon:Icon(Icons.emoji_events_rounded),label:'إنجازاتي'),
          NavigationDestination(icon:Icon(Icons.family_restroom_rounded),label:'للأهل'),
        ]),
    ));
  }
  void openLesson(Subject s,Lesson l){
    Navigator.of(context).push(MaterialPageRoute(builder:(_)=>LessonPage(subject:s,lesson:l,isDone:done.contains('${s.title}|${l.title}'),onCorrect:()=>saveProgress('${s.title}|${l.title}'))));
  }
  Future<void> resetProgress() async {
    final ok=await showDialog<bool>(context:context,builder:(ctx)=>AlertDialog(title:const Text('إعادة ضبط التقدم؟'),content:const Text('سيتم حذف النجوم والدروس المنجزة من هذا الجهاز.'),actions:[TextButton(onPressed:()=>Navigator.pop(ctx,false),child:const Text('إلغاء')),FilledButton(onPressed:()=>Navigator.pop(ctx,true),child:const Text('إعادة الضبط'))]));
    if(ok==true){final p=await SharedPreferences.getInstance();await p.remove('done');await p.setInt('stars',0);setState(() { done.clear(); stars=0; completed=0; });}
  }
}

class HomePage extends StatelessWidget {
 final String name;final int stars,completed;final VoidCallback onEdit,onStart;final void Function(Subject,Lesson) onLesson;
 const HomePage({super.key,required this.name,required this.stars,required this.completed,required this.onEdit,required this.onStart,required this.onLesson});
 @override Widget build(BuildContext context)=>ListView(padding:const EdgeInsets.all(20),children:[
  Row(children:[const CircleAvatar(backgroundColor:Color(0xFFFFE6B5),child:Text('🎓',style:TextStyle(fontSize:25))),const SizedBox(width:10),Expanded(child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[Text('أهلاً يا $name!',style:const TextStyle(color:navy,fontSize:21,fontWeight:FontWeight.bold)),const Text('هل أنت مستعد لرحلة التعلم؟',style:TextStyle(color:Colors.black54))])),IconButton(onPressed:onEdit,icon:const Icon(Icons.edit,color:teal))]),
  const SizedBox(height:20),
  Container(padding:const EdgeInsets.all(22),decoration:BoxDecoration(gradient:const LinearGradient(colors:[navy,Color(0xFF285878)]),borderRadius:BorderRadius.circular(26)),child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[
   const Text('كل يوم نتعلم شيئاً جديداً ✨',style:TextStyle(color:Colors.white,fontSize:20,fontWeight:FontWeight.bold)),
   const SizedBox(height:8),const Text('خطوة صغيرة اليوم، نجاح كبير غداً!',style:TextStyle(color:Colors.white70)),
   const SizedBox(height:18),Row(children:[_stat('⭐','$stars','نجمة'),const SizedBox(width:12),_stat('📚','$completed','درس مكتمل')]),
   const SizedBox(height:18),SizedBox(width:double.infinity,child:FilledButton(style:FilledButton.styleFrom(backgroundColor:gold,foregroundColor:navy),onPressed:onStart,child:const Text('ابدأ التعلم  ←',style:TextStyle(fontWeight:FontWeight.bold)))),
  ])),
  const SizedBox(height:18),
  const Row(children:[LearningBuddy(),SizedBox(width:12),Expanded(child:Text('أنا بومة تعليمية! هيا نتعلم ونلعب معاً 🦉',style:TextStyle(fontSize:16,fontWeight:FontWeight.bold,color:navy)))]),
  const SizedBox(height:14),
  Wrap(spacing:10,runSpacing:10,children:[
   _toolShortcut(context,'✏️','الرسم والكتابة',const DrawingPracticePage()),
   _toolShortcut(context,'🎧','استمع واختر',const ListeningGamePage()),
   _toolShortcut(context,'🏅','اختبار الوحدة',const UnitExamPage()),
  ]),
  const SizedBox(height:24),const Text('ماذا سنتعلم اليوم؟',style:TextStyle(fontSize:20,fontWeight:FontWeight.bold,color:navy)),
  const SizedBox(height:12),...subjects.map((s)=>Padding(padding:const EdgeInsets.only(bottom:12),child:SubjectCard(subject:s,onTap:()=>onLesson(s,s.lessons.first),progress:0))),
 ]);
}
Widget _stat(String emoji,String value,String label)=>Expanded(child:Container(padding:const EdgeInsets.all(12),decoration:BoxDecoration(color:Colors.white.withValues(alpha:.13),borderRadius:BorderRadius.circular(16)),child:Row(children:[Text(emoji,style:const TextStyle(fontSize:22)),const SizedBox(width:8),Column(crossAxisAlignment:CrossAxisAlignment.start,children:[Text(value,style:const TextStyle(color:Colors.white,fontSize:20,fontWeight:FontWeight.bold)),Text(label,style:const TextStyle(color:Colors.white70,fontSize:12))])])));

Widget _toolShortcut(BuildContext context,String emoji,String label,Widget page)=>SizedBox(width:MediaQuery.of(context).size.width/3-22,child:Card(color:Colors.white,elevation:0,child:InkWell(borderRadius:BorderRadius.circular(16),onTap:()=>Navigator.push(context,MaterialPageRoute(builder:(_)=>page)),child:Padding(padding:const EdgeInsets.symmetric(vertical:16,horizontal:6),child:Column(children:[Text(emoji,style:const TextStyle(fontSize:27)),const SizedBox(height:6),Text(label,textAlign:TextAlign.center,style:const TextStyle(fontSize:13,fontWeight:FontWeight.bold,color:navy))])))));

class SubjectsPage extends StatelessWidget {
 final void Function(Subject,Lesson) onLesson;final Set<String> done;
 const SubjectsPage({super.key,required this.onLesson,required this.done});
 @override Widget build(BuildContext context)=>ListView(padding:const EdgeInsets.all(20),children:[
  const Text('المواد الدراسية',style:TextStyle(fontSize:26,fontWeight:FontWeight.bold,color:navy)),
  const SizedBox(height:10),
  SizedBox(width:double.infinity,child:FilledButton.icon(onPressed:()=>Navigator.push(context,MaterialPageRoute(builder:(_)=>const CurriculumPage())),icon:const Icon(Icons.menu_book_rounded),label:const Text('افتح المنهج العراقي الكامل حسب الكتب'))),
  const Text('اختر مادة ولنبدأ المغامرة!'),const SizedBox(height:18),
  ...subjects.map((s)=>Card(color:s.color,elevation:0,shape:RoundedRectangleBorder(borderRadius:BorderRadius.circular(20)),child:ExpansionTile(leading:Text(s.emoji,style:const TextStyle(fontSize:30)),title:Text(s.title,style:const TextStyle(fontWeight:FontWeight.bold,color:navy)),subtitle:Text(s.subtitle),children:s.lessons.map((l)=>ListTile(title:Text(l.title),subtitle:Text(l.description),trailing:Icon(done.contains('${s.title}|${l.title}')?Icons.check_circle:Icons.play_circle_fill,color:teal),onTap:()=>onLesson(s,l))).toList())))
 ]);
}
class SubjectCard extends StatelessWidget {
 final Subject subject;final VoidCallback onTap;final int progress;
 const SubjectCard({super.key,required this.subject,required this.onTap,required this.progress});
 @override Widget build(BuildContext context)=>Material(color:subject.color,borderRadius:BorderRadius.circular(20),child:InkWell(borderRadius:BorderRadius.circular(20),onTap:onTap,child:Padding(padding:const EdgeInsets.all(16),child:Row(children:[Text(subject.emoji,style:const TextStyle(fontSize:32)),const SizedBox(width:14),Expanded(child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[Text(subject.title,style:const TextStyle(fontWeight:FontWeight.bold,fontSize:16,color:navy)),Text(subject.subtitle,style:const TextStyle(color:Colors.black54))])),const Icon(Icons.arrow_forward_ios,size:16,color:navy)]))));
}

class LessonPage extends StatefulWidget {
 final Subject subject;final Lesson lesson;final bool isDone;final VoidCallback onCorrect;
 const LessonPage({super.key,required this.subject,required this.lesson,required this.isDone,required this.onCorrect});
 @override State<LessonPage> createState()=>_LessonPageState();
}
class _LessonPageState extends State<LessonPage>{
 int? selected;bool answered=false;
 @override Widget build(BuildContext context)=>Directionality(textDirection:TextDirection.rtl,child:Scaffold(appBar:AppBar(title:Text(widget.subject.title)),body:ListView(padding:const EdgeInsets.all(22),children:[
  Container(height:150,decoration:BoxDecoration(color:widget.subject.color,borderRadius:BorderRadius.circular(26)),child:Center(child:Text(widget.lesson.emoji,style:const TextStyle(fontSize:76)))),
  const SizedBox(height:22),Text(widget.lesson.title,style:const TextStyle(fontSize:25,fontWeight:FontWeight.bold,color:navy)),
  const SizedBox(height:8),Text(widget.lesson.description,style:const TextStyle(fontSize:18,color:Colors.black87)),
  const SizedBox(height:12),
  Row(children:[
   const LearningBuddy(),const SizedBox(width:12),
   Expanded(child:OutlinedButton.icon(onPressed:()=>TaleemiVoice.speak('${widget.lesson.title}. ${widget.lesson.description}'),icon:const Icon(Icons.volume_up),label:const Text('استمع للحرف والكلمة'))),
  ]),
  const SizedBox(height:24),Container(padding:const EdgeInsets.all(18),decoration:BoxDecoration(color:Colors.white,borderRadius:BorderRadius.circular(20)),child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[
   const Text('هيا نختبر معلوماتك! 🧠',style:TextStyle(fontSize:18,fontWeight:FontWeight.bold,color:navy)),
   const SizedBox(height:14),Text(widget.lesson.question,style:const TextStyle(fontSize:18)),
   const SizedBox(height:12),...List.generate(widget.lesson.answers.length,(i)=>Padding(padding:const EdgeInsets.only(bottom:9),child:SizedBox(width:double.infinity,child:OutlinedButton(style:OutlinedButton.styleFrom(backgroundColor:selected==i?(answered?(i==widget.lesson.correct?const Color(0xFFDDF5E5):const Color(0xFFFFE3DE)):const Color(0xFFE4F5F2)):Colors.white,side:BorderSide(color:selected==i?teal:Colors.black12),padding:const EdgeInsets.symmetric(vertical:14)),onPressed:answered?null:()=>setState(()=>selected=i),child:Text(widget.lesson.answers[i],style:const TextStyle(fontSize:17,color:navy)))))),
   if(answered)Padding(padding:const EdgeInsets.symmetric(vertical:8),child:Text(selected==widget.lesson.correct?'أحسنت! إجابة رائعة ⭐':'محاولة جميلة! لنحاول مرة أخرى 💪',style:TextStyle(fontWeight:FontWeight.bold,color:selected==widget.lesson.correct?teal:coral))),
   SizedBox(width:double.infinity,child:FilledButton(onPressed:selected==null?null:()=>setState((){if(!answered){answered=true;if (selected == widget.lesson.correct) { widget.onCorrect(); }}else if(selected!=widget.lesson.correct){answered=false;selected=null;}else { Navigator.pop(context); }}),child:Text(!answered?'تحقق من الإجابة':selected==widget.lesson.correct?'إنهاء الدرس':'حاول مجدداً'))),
  ])),
 ])));
}

class AchievementsPage extends StatelessWidget {
 final int stars,completed,total;
 const AchievementsPage({super.key,required this.stars,required this.completed,required this.total});
 @override Widget build(BuildContext context)=>ListView(padding:const EdgeInsets.all(22),children:[
  const Text('إنجازاتي 🏆',style:TextStyle(fontSize:26,fontWeight:FontWeight.bold,color:navy)),
  const SizedBox(height:20),Container(padding:const EdgeInsets.all(24),decoration:BoxDecoration(color:const Color(0xFFFFEFC7),borderRadius:BorderRadius.circular(24)),child:Column(children:[const Text('⭐',style:TextStyle(fontSize:58)),Text('$stars نجمة',style:const TextStyle(fontSize:26,fontWeight:FontWeight.bold,color:navy)),const Text('كل إجابة صحيحة تقربك من هدفك!')])),
  const SizedBox(height:24),Text('الدروس المكتملة: $completed من $total',style:const TextStyle(fontSize:18,fontWeight:FontWeight.bold,color:navy)),
  const SizedBox(height:10),LinearProgressIndicator(value:total==0?0:completed/total,minHeight:12,borderRadius:BorderRadius.circular(10),color:teal,backgroundColor:Colors.black12),
  const SizedBox(height:24),const Text('استمر، أنت بطل التعلم! 🌟',style:TextStyle(fontSize:18)),
 ]);
}

class ParentPage extends StatelessWidget {
 final String name;final int stars,completed;final Set<String> done;final VoidCallback onEdit,onReset;
 const ParentPage({super.key,required this.name,required this.stars,required this.completed,required this.done,required this.onEdit,required this.onReset});
 @override Widget build(BuildContext context)=>ListView(padding:const EdgeInsets.all(22),children:[
  const Text('ركن الأهل 👨‍👩‍👧',style:TextStyle(fontSize:26,fontWeight:FontWeight.bold,color:navy)),
  const SizedBox(height:8),const Text('تابع تقدم طفلك وشجعه باستمرار.'),
  const SizedBox(height:20),Card(color:Colors.white,elevation:0,child:Column(children:[
   ListTile(leading:const Icon(Icons.person,color:teal),title:const Text('اسم المتعلم'),subtitle:Text(name),trailing:const Icon(Icons.edit),onTap:onEdit),
   const Divider(height:1),ListTile(leading:const Icon(Icons.star,color:gold),title:const Text('مجموع النجوم'),subtitle:Text('$stars نجمة')),
   const Divider(height:1),ListTile(leading:const Icon(Icons.menu_book,color:teal),title:const Text('الدروس المكتملة'),subtitle:Text('$completed درس')),
  ])),
  const SizedBox(height:14),FilledButton.icon(onPressed:()=>Navigator.push(context,MaterialPageRoute(builder:(_)=>OfflineReportPage(completed:done))),icon:const Icon(Icons.analytics_outlined),label:const Text('عرض التقرير التفصيلي')),
  const SizedBox(height:18),OutlinedButton.icon(onPressed:onReset,icon:const Icon(Icons.restart_alt),label:const Text('إعادة ضبط تقدم التعلم'),style:OutlinedButton.styleFrom(foregroundColor:coral,padding:const EdgeInsets.all(15))),
  const SizedBox(height:24),const Text('تعليمي – رفيق طفلك في أولى خطوات التعلم.',textAlign:TextAlign.center,style:TextStyle(color:Colors.black54)),
 ]);
}
