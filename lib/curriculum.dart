// ignore_for_file: deprecated_member_use
import 'package:flutter/material.dart';
import 'learning_tools.dart';

class CurriculumItem {
  final String title;
  final int page;
  const CurriculumItem(this.title, this.page);
}
class CurriculumUnit {
  final String title;
  final int firstPage, lastPage;
  final List<CurriculumItem> items;
  const CurriculumUnit(this.title, this.firstPage, this.lastPage, this.items);
}
class CurriculumBook {
  final String title, edition, icon;
  final List<CurriculumUnit> units;
  const CurriculumBook(this.title, this.edition, this.icon, this.units);
}

const iraqiGradeOneBooks = <CurriculumBook>[
  CurriculumBook('قراءتي الجديدة', 'الطبعة الأولى 2026', '📖', [
    CurriculumUnit('التهيئة',7,16,[CurriculumItem('الاستعداد المدرسي والتهيئة السمعية والكتابية',7),CurriculumItem('الوعي الصوتي وأصوات المد القصيرة والطويلة',7)]),
    CurriculumUnit('الوحدة الأولى: أسرتي',17,30,[CurriculumItem('الاستماع والمحادثة والقراءة',17),CurriculumItem('حرف ب',18),CurriculumItem('حرف م',21),CurriculumItem('حرف د',24),CurriculumItem('حرف ف',27),CurriculumItem('نشيد ماما بابا',30)]),
    CurriculumUnit('الوحدة الثانية: مدرستي',31,48,[CurriculumItem('الاستماع والمحادثة والقراءة',31),CurriculumItem('حرف ر',32),CurriculumItem('حرف س',35),CurriculumItem('حرف ن',38),CurriculumItem('حرف ت',41),CurriculumItem('حرف ة',44),CurriculumItem('تنوين الضم',47),CurriculumItem('نشيد مدرستي',48)]),
    CurriculumUnit('الوحدة الثالثة: وطني',49,70,[CurriculumItem('الاستماع والمحادثة والقراءة',49),CurriculumItem('حرف و',50),CurriculumItem('حرف ي',53),CurriculumItem('حرف ق',56),CurriculumItem('حرف ل',59),CurriculumItem('حرف ط',62),CurriculumItem('حرف ع',65),CurriculumItem('تنوين الفتح',68),CurriculumItem('نشيد نحن أطفال العراق',70)]),
    CurriculumUnit('الوحدة الرابعة: صحتي وبيئتي',71,88,[CurriculumItem('الاستماع والمحادثة والقراءة',71),CurriculumItem('حرف ح',72),CurriculumItem('حرف ش',75),CurriculumItem('حرف ز',78),CurriculumItem('حرف ج',81),CurriculumItem('حرف ص',84),CurriculumItem('تنوين الكسر',87)]),
    CurriculumUnit('الوحدة الخامسة: هواياتي وألعابي',89,108,[CurriculumItem('الاستماع والمحادثة والقراءة',89),CurriculumItem('حرف أ',90),CurriculumItem('حرف ض',93),CurriculumItem('حرف خ',96),CurriculumItem('حرف ث',99),CurriculumItem('حرف ك',102),CurriculumItem('الشدة',105),CurriculumItem('نشيد نغني',108)]),
    CurriculumUnit('الوحدة السادسة: العالم من حولي',109,128,[CurriculumItem('الاستماع والمحادثة والقراءة',109),CurriculumItem('حرف غ',110),CurriculumItem('حرف هـ',114),CurriculumItem('حرف ذ',118),CurriculumItem('حرف ظ',122),CurriculumItem('اللام الشمسية واللام القمرية',126),CurriculumItem('نشيد الحاسوب',128)]),
  ]),
  CurriculumBook('الرياضيات','الطبعة العاشرة 2025','🔢',[
    CurriculumUnit('الفصل الأول: الأنماط والأعداد حتى 20',6,31,[CurriculumItem('الأنماط',8),CurriculumItem('العددان 1 و2',10),CurriculumItem('العددان 3 و4',12),CurriculumItem('العددان 5 و6',14),CurriculumItem('الأعداد 7 و8 و9',16),CurriculumItem('العدد صفر',18),CurriculumItem('العدد 10',20),CurriculumItem('الأعداد 11 إلى 15',22),CurriculumItem('الأعداد 16 إلى 20 وخطة حل المسألة',27)]),
    CurriculumUnit('الفصل الثاني: مقارنة الأعداد وترتيبها',32,53,[CurriculumItem('مقارنة الأعداد حتى 9',32),CurriculumItem('السابق والتالي وبين العددين',36),CurriculumItem('ترتيب الأعداد حتى 9',40),CurriculumItem('الأعداد الترتيبية',44),CurriculumItem('مقارنة الأعداد حتى 20 وترتيبها',48)]),
    CurriculumUnit('الفصل الثالث: الجمع والطرح حتى 10',54,79,[CurriculumItem('قصص الجمع',54),CurriculumItem('جمع الصفر والعدد مع نفسه',58),CurriculumItem('تكوين الأعداد والجمع حتى 6',62),CurriculumItem('تكوين الأعداد والجمع حتى 10',66),CurriculumItem('مفهوم الطرح وحقائقه',70),CurriculumItem('طرح الصفر وطرح الكل والحقائق المترابطة',74)]),
    CurriculumUnit('الفصل الرابع: التصنيف والتمثيل بمخططات الصور',80,111,[CurriculumItem('تصنيف الأشياء بحسب اللون أو الشكل أو النوع',82),CurriculumItem('التمثيل بمخططات الصور وقراءتها',88)]),
    CurriculumUnit('الفصل الخامس: الجمع حتى العدد 20',112,127,[CurriculumItem('الجمع بإضافة 1 و2 و3',114),CurriculumItem('الجمع على خط الأعداد',118),CurriculumItem('الجمع مع نفسه وبتكوين العدد 10',122)]),
    CurriculumUnit('الفصل السادس: الطرح حتى 20',128,153,[CurriculumItem('الطرح بالعد إلى الوراء وخط الأعداد',130),CurriculumItem('الطرح بالمقارنة',138),CurriculumItem('العلاقة بين الجمع والطرح والحقائق المترابطة',144)]),
    CurriculumUnit('الفصل السابع: الهندسة والقياس',154,175,[CurriculumItem('أيام الأسبوع وقراءة الوقت',156),CurriculumItem('الكسور',160),CurriculumItem('قياس الأطوال بوحدات غير معيارية',164),CurriculumItem('المجسمات والأشكال المستوية',168)]),
    CurriculumUnit('الفصل الثامن: الأعداد حتى 99 والقيمة المكانية',176,187,[CurriculumItem('العشرات والآحاد حتى 99',178),CurriculumItem('الأنماط ولوحة المئة والعد بالاثنينات والخمسات والعشرات',182),CurriculumItem('مقارنة الأعداد حتى 99 وترتيبها',184)]),
    CurriculumUnit('الفصل التاسع: الجمع والطرح حتى 99 دون إعادة تسمية',176,188,[CurriculumItem('جمع العشرات وطرحها',177),CurriculumItem('جمع عددين من مرتبتين حتى 99',180),CurriculumItem('طرح عددين من مرتبتين',184)]),
  ]),
  CurriculumBook('العلوم','الطبعة الحادية عشرة 2025','🔬',[
    CurriculumUnit('الوحدة الأولى: الكائنات الحية واحتياجاتها',22,53,[CurriculumItem('الكائنات الحية والأشياء غير الحية',24),CurriculumItem('احتياجات الكائنات الحية',30),CurriculumItem('النمو والتكاثر في الإنسان والحيوانات',40),CurriculumItem('النمو والتكاثر في النباتات',46)]),
    CurriculumUnit('الوحدة الثانية: تركيب أجسام الكائنات الحية',54,85,[CurriculumItem('أجزاء النباتات',56),CurriculumItem('أجزاء أجسام الحيوانات',62),CurriculumItem('أجزاء جسم الإنسان',72),CurriculumItem('الحواس الخمس',78)]),
    CurriculumUnit('الوحدة الثالثة: البيئة الطبيعية',86,111,[CurriculumItem('البيئة اليابسة',88),CurriculumItem('البيئة المائية',92),CurriculumItem('الحياة في البيئة اليابسة',100),CurriculumItem('الحياة في البيئة المائية',106)]),
    CurriculumUnit('الوحدة الرابعة: المادة',112,143,[CurriculumItem('المادة وأهميتها',114),CurriculumItem('وصف المادة',120),CurriculumItem('المخاليط',130),CurriculumItem('الطفو والغوص',136)]),
    CurriculumUnit('الوحدة الخامسة: الطاقة والحركة',144,175,[CurriculumItem('الحرارة والكهرباء',146),CurriculumItem('الضوء والصوت',152),CurriculumItem('الموقع والحركة',162),CurriculumItem('القوة',168)]),
    CurriculumUnit('الوحدة السادسة: أرضنا',176,200,[CurriculumItem('اليابسة والماء',178),CurriculumItem('تغيرات اليابسة',182),CurriculumItem('الشتاء والربيع',190),CurriculumItem('الصيف والخريف',194),CurriculumItem('احتياطات السلامة في البيت وخارجه',200)]),
  ]),
  CurriculumBook('English for Iraq – 1st Primary','Pupil’s Book','🇬🇧',[
    CurriculumUnit('Unit 1: Hello',8,14,[CurriculumItem('Alphabet letters a–f',8),CurriculumItem('Words: apple, ant, ball, bus, car, cat, dog, duck, egg, elephant, fish, flower',8),CurriculumItem('Greetings: Hello, Goodbye, What’s your name? I’m…',8)]),
    CurriculumUnit('Unit 2: My school',15,22,[CurriculumItem('Alphabet letters g–l',15),CurriculumItem('Classroom objects and colours',15),CurriculumItem('Classroom instructions: Stand up, Sit down, Hands up, Hands down, Turn around',15)]),
    CurriculumUnit('Unit 3: My toys',23,30,[CurriculumItem('Alphabet letters m–s',23),CurriculumItem('Toys and numbers 1–10',23),CurriculumItem('How many toys? What is it? How old are you?',23)]),
    CurriculumUnit('Unit 4: Revision',31,34,[CurriculumItem('Alphabet letters u–z',31),CurriculumItem('Revision and story: Happy birthday!',31),CurriculumItem('Project: Make a numbers poster',31)]),
    CurriculumUnit('Unit 5: At the zoo',35,46,[CurriculumItem('Animals: camel, tiger, penguin',35),CurriculumItem('Colours and adjectives: big, funny, little, long',35),CurriculumItem('Zoo language: How many? Where’s the...? There is / There are',35),CurriculumItem('Project: Make an animal mask',35)]),
    CurriculumUnit('Unit 6: My body',47,58,[CurriculumItem('Parts of the body: head, toes, ears, nose, hands, eyes, body, arm, leg, feet',47),CurriculumItem('Language: My nose. My eyes. I have… I wash my…',47),CurriculumItem('Story: At the Zoo',47)]),
    CurriculumUnit('Unit 7: My family',59,70,[CurriculumItem('Family: dad, mum, sister, brother, grandma, grandpa',59),CurriculumItem('In the house: bed, bin, chair, desk, door, roof, table, wall, window',59),CurriculumItem('Project: Draw your family',59)]),
    CurriculumUnit('Unit 8: Revision',71,96,[CurriculumItem('Revision',71),CurriculumItem('Story: Ahmed’s dream',71),CurriculumItem('Transcripts and picture dictionary',71)]),
  ]),
  CurriculumBook('القرآن الكريم والتربية الإسلامية','الطبعة الخامسة عشرة 2025','🕌',[
    CurriculumUnit('دروس الحفظ والعقيدة والحديث والسيرة والآداب',5,55,[
      CurriculumItem('سورة الفاتحة (للحفظ)',5),CurriculumItem('هوية المسلم (للحفظ)',6),CurriculumItem('سورة الإخلاص (للحفظ والشرح)',13),CurriculumItem('أركان الإيمان',16),CurriculumItem('حديث نبوي شريف: في رضا الوالدين',18),CurriculumItem('سورة الكوثر (للحفظ والشرح)',19),CurriculumItem('درس في العقيدة: من أركان الإسلام',22),CurriculumItem('حديث نبوي شريف: عمل المعروف',27),CurriculumItem('سورة النصر (للحفظ والشرح)',31),CurriculumItem('حديث نبوي شريف في آداب الطعام',33),CurriculumItem('السيرة النبوية',34),CurriculumItem('سورة العصر (للحفظ والشرح)',39),CurriculumItem('حديث نبوي شريف: أخلاق المسلم',41),CurriculumItem('آداب إسلامية: تحية الإسلام',42),CurriculumItem('من السيرة النبوية الشريفة',44),CurriculumItem('آداب إسلامية: قصة في كف الأذى',49),CurriculumItem('سورة المسد (للحفظ والشرح)',53),CurriculumItem('آداب إسلامية: من صفات المسلم',55)
    ]),
  ]),
];

class CurriculumPage extends StatelessWidget {
  const CurriculumPage({super.key});
  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('المنهج العراقي للصف الأول')),
    body: ListView(padding: const EdgeInsets.all(16), children: [
      const Text('المحتوى أدناه مفهرس من الكتب المدرسية المرفوعة. رقم الصفحة يساعدك على الرجوع إلى المصدر.', style: TextStyle(fontSize: 15)),
      const SizedBox(height: 12),
      ...iraqiGradeOneBooks.map((book) => Card(
        color: Colors.white, elevation: 0,
        child: ExpansionTile(
          leading: Text(book.icon, style: const TextStyle(fontSize: 28)),
          title: Text(book.title, style: const TextStyle(fontWeight: FontWeight.bold)),
          subtitle: Text(book.edition),
          children: book.units.map((unit) => ExpansionTile(
            title: Text(unit.title),
            subtitle: Text('${unit.items.length} موضوعاً'),
            children: unit.items.map((item) => ListTile(
              title: Text(item.title),
              subtitle: Text('صفحة ${item.page}'),
              trailing: const Icon(Icons.arrow_forward_ios, size: 14),
              onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => CurriculumItemPage(book: book, unit: unit, item: item))),
            )).toList(),
          )).toList(),
        ),
      )),
    ]),
  );
}

class CurriculumItemPage extends StatefulWidget {
  final CurriculumBook book;
  final CurriculumUnit unit;
  final CurriculumItem item;
  const CurriculumItemPage({super.key, required this.book, required this.unit, required this.item});
  @override
  State<CurriculumItemPage> createState() => _CurriculumItemPageState();
}

class _CurriculumItemPageState extends State<CurriculumItemPage> {
  int? selected;
  bool checked = false;
  bool get isMath => widget.book.title.contains('رياضيات');
  bool get isScience => widget.book.title.contains('علوم');
  bool get isEnglish => widget.book.title.contains('English');
  bool get isIslamic => widget.book.title.contains('الإسلامية') || widget.book.title.contains('القرآن');
  String get visual {
    final t = widget.item.title;
    if (t.contains('حرف') || t.contains('التهيئة')) return '🔤';
    if (t.contains('عدد') || t.contains('جمع') || t.contains('طرح') || t.contains('الأعداد')) return '🔢';
    if (t.contains('نبات') || t.contains('أرض') || t.contains('بيئة')) return '🌱';
    if (t.contains('حيوان') || t.contains('الكائنات')) return '🐾';
    if (t.contains('ماء') || t.contains('مائية')) return '💧';
    if (t.contains('جسم') || t.contains('الحواس')) return '🧍';
    if (t.contains('صوت') || t.contains('استماع')) return '🎧';
    if (t.contains('شكل') || t.contains('هندسة')) return '🔺';
    if (isEnglish) return '🅰️';
    if (isIslamic) return '🕌';
    if (isMath) return '🧮';
    if (isScience) return '🔬';
    return '📚';
  }

  List<String> get choices {
    final others = widget.unit.items
        .where((x) => x.title != widget.item.title)
        .map((x) => x.title)
        .toList();
    final result = <String>[widget.item.title, ...others.take(3)];
    while (result.length < 4) {
      result.addAll(['راجع موضوع الوحدة', 'استمع إلى عنوان الدرس']);
    }
    final options = result.take(4).toList();
    final shift = widget.item.page % 4;
    return [...options.skip(shift), ...options.take(shift)];
  }

  int get correctIndex => (4 - (widget.item.page % 4)) % 4;

  @override
  void dispose() {
    TaleemiVoice.stop();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final explanation = 'درسنا اليوم هو: ${widget.item.title}. نحن نتعلم هذا الموضوع ضمن ${widget.unit.title}. افتح الكتاب المدرسي عند الصفحة ${widget.item.page}، وشاهد الصور والأنشطة، ثم أجب عن سؤال التذكر.';
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        appBar: AppBar(title: Text(widget.book.title)),
        body: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            Text(widget.unit.title, style: const TextStyle(color: Color(0xFF21A99A), fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            Text(widget.item.title, style: const TextStyle(fontSize: 25, fontWeight: FontWeight.bold, color: Color(0xFF17324D))),
            Text('المرجع: صفحة ${widget.item.page} من الكتاب المدرسي', style: const TextStyle(color: Colors.black54)),
            const SizedBox(height: 18),
            Container(
              padding: const EdgeInsets.all(22),
              decoration: BoxDecoration(
                gradient: const LinearGradient(colors: [Color(0xFFE7F5F1), Color(0xFFFFF1D9)]),
                borderRadius: BorderRadius.circular(26),
              ),
              child: Column(children: [
                Text(visual, style: const TextStyle(fontSize: 82)),
                const SizedBox(height: 10),
                Text(widget.item.title, textAlign: TextAlign.center,
                  style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Color(0xFF17324D))),
                const SizedBox(height: 8),
                const Text('شاهد الرمز، المسه، واستمع إلى اسم الدرس', textAlign: TextAlign.center),
                const SizedBox(height: 12),
                FilledButton.icon(
                  onPressed: () => TaleemiVoice.speak('${widget.item.title}. صفحة ${widget.item.page}. ${widget.unit.title}'),
                  icon: const Icon(Icons.volume_up_rounded), label: const Text('استمع إلى الدرس'),
                ),
              ]),
            ),
            const SizedBox(height: 18),
            const Text('اقرأ وتعلّم', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(18)),
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text(explanation, style: const TextStyle(fontSize: 18, height: 1.7)),
                const SizedBox(height: 10),
                OutlinedButton.icon(
                  onPressed: () => TaleemiVoice.speak(explanation),
                  icon: const Icon(Icons.play_circle_outline), label: const Text('اقرأ الشرح بصوت'),
                ),
              ]),
            ),
            const SizedBox(height: 18),
            const Text('نشاط بصري وتفاعلي', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            Text('المس البطاقة التي تحمل عنوان درسنا:', style: const TextStyle(fontSize: 16)),
            const SizedBox(height: 8),
            ...List.generate(choices.length, (i) => Padding(
              padding: const EdgeInsets.only(bottom: 9),
              child: OutlinedButton(
                style: OutlinedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 15, horizontal: 12),
                  backgroundColor: selected == i
                      ? (checked ? (i == correctIndex ? const Color(0xFFDDF5E5) : const Color(0xFFFFE5DF)) : const Color(0xFFE7F5F1))
                      : Colors.white,
                  side: BorderSide(color: selected == i ? const Color(0xFF21A99A) : Colors.black26),
                ),
                onPressed: checked ? null : () => setState(() => selected = i),
                child: Row(children: [
                  Text(['①','②','③','④'][i], style: const TextStyle(fontSize: 19)),
                  const SizedBox(width: 10),
                  Expanded(child: Text(choices[i], textAlign: TextAlign.right)),
                ]),
              ),
            )),
            FilledButton(
              onPressed: selected == null ? null : () {
                if (!checked) {
                  setState(() => checked = true);
                  TaleemiVoice.speak(selected == correctIndex ? 'أحسنت، هذا عنوان درسنا' : 'حاول مرة أخرى، استمع إلى عنوان الدرس');
                } else if (selected == correctIndex) {
                  Navigator.pop(context);
                } else {
                  setState(() { checked = false; selected = null; });
                }
              },
              child: Text(!checked ? 'تحقق من إجابتي' : selected == correctIndex ? 'أنهيت النشاط' : 'أعد المحاولة'),
            ),
            if (checked)
              Padding(
                padding: const EdgeInsets.only(top: 10),
                child: Text(selected == correctIndex ? 'أحسنت! ⭐ تذكرت عنوان الدرس.' : 'لا بأس، استمع مرة أخرى ثم حاول.', style: const TextStyle(fontWeight: FontWeight.bold)),
              ),
            const SizedBox(height: 16),
            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(color: const Color(0xFFFFF1D9), borderRadius: BorderRadius.circular(16)),
              child: const Text('ملاحظة للأهل: هذا نشاط تفاعلي تمهيدي مرتبط بعنوان الدرس ورقم صفحته. يجب الرجوع إلى الصفحة الأصلية لتنفيذ نصوص الكتاب وصوره وتمارينه؛ لن ننسب إلى الكتاب شرحاً أو سؤالاً غير موجود فيه.', style: TextStyle(height: 1.5)),
            ),
          ],
        ),
      ),
    );
  }
}
