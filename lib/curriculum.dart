// ignore_for_file: deprecated_member_use
import 'package:flutter/material.dart';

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
            subtitle: Text('صفحات ${unit.firstPage}–${unit.lastPage} • ${unit.items.length} موضوعاً'),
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

class CurriculumItemPage extends StatelessWidget {
  final CurriculumBook book;
  final CurriculumUnit unit;
  final CurriculumItem item;
  const CurriculumItemPage({super.key, required this.book, required this.unit, required this.item});
  @override
  Widget build(BuildContext context) {
    final start = unit.items.indexOf(item);
    final options = List.generate(3, (i) => unit.items[(start + i) % unit.items.length].title);
    const answer = 0;
    return Scaffold(
      appBar: AppBar(title: Text(book.title)),
      body: ListView(padding: const EdgeInsets.all(20), children: [
        Text(unit.title, style: const TextStyle(color: Color(0xFF21A99A), fontWeight: FontWeight.bold)),
        const SizedBox(height: 8),
        Text(item.title, style: const TextStyle(fontSize: 23, fontWeight: FontWeight.bold, color: Color(0xFF17324D))),
        Text('المرجع: صفحة ${item.page} من الكتاب المدرسي', style: const TextStyle(color: Colors.black54)),
        const SizedBox(height: 18),
        const Text('نشاط التعلم', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
        const SizedBox(height: 8),
        Text('راجع هذا الموضوع في الكتاب، ثم اقرأ عنوانه بصوت واضح وناقشه مع المعلم أو ولي الأمر. نفّذ الأنشطة الموجودة في الصفحة المشار إليها.', style: const TextStyle(fontSize: 17, height: 1.5)),
        const SizedBox(height: 22),
        const Text('اختبر تذكرك لموضوع الدرس', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
        const SizedBox(height: 8),
        ...options.asMap().entries.map((entry) => Padding(
          padding: const EdgeInsets.only(bottom: 8),
          child: OutlinedButton(
            onPressed: () => ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(entry.key == answer ? 'أحسنت! هذا عنوان الدرس الصحيح.' : 'راجع عنوان الدرس في الكتاب ثم حاول مرة أخرى.'))),
            child: Text(entry.value),
          ),
        )),
        const SizedBox(height: 8),
        const Text('تنبيه: هذا فهرس دروس مرتبط بصفحات الكتب، وليس بديلاً عن نصوص وأنشطة الكتاب الأصلية.', style: TextStyle(color: Colors.black54)),
      ]),
    );
  }
}
