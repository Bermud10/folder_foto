import 'package:flutter/material.dart';
import 'package:folder_foto/widgets/zoomable_image.dart';

class Skipetr extends StatefulWidget {
  const Skipetr({super.key});

  @override
  State<Skipetr> createState() => SkipetrState();
}

class SkipetrState extends State<Skipetr> {

  String settings = """Для настройки скипетра в первую очередь неообходимо установить на нем правильный:
  адрес устройства, четность и скорость передачи данных.
  Для этого необходимо нажать кнопку меню, ввести пароль (все 0), в настройках перейти в раздел интерфейсы и выбрать RS485.
  В этом разделе установить скорость и адрес в соответствии с прошивкой панели, четность чаше всего "нет"
  """;


var styleLable = TextStyle(fontSize: 20, fontWeight: FontWeight.w700);

Widget getLable(String lable){
  return Column(
    children: [
      SizedBox(height: 20),
        Text(
          lable,
          style: styleLable
        ),
    ],
  );
}

 Widget _buildCollapsibleText(String title, String text) {
  return Theme(
    data: Theme.of(context).copyWith(
      dividerColor: Colors.transparent,
    ),
    child: ExpansionTile(
      expandedCrossAxisAlignment: CrossAxisAlignment.start,
      title: Text(
        title,
        style: styleLable,
        textAlign: TextAlign.center,
      ),
      trailing: const Icon(Icons.expand_more, size: 28),
      collapsedShape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: const BorderSide(color: Colors.grey, width: 1),
      ),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: const BorderSide(color: Colors.grey, width: 1),
      ),
      clipBehavior: Clip.antiAlias,
      childrenPadding: EdgeInsets.zero,
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
          child: Text(text),
        ),
      ],
    ),
  );
}

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Плата USC'),
        backgroundColor: Theme.of(context).colorScheme.primary,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: SingleChildScrollView(
          child: Column(
            children: [
              // SizedBox(height: 8),
              Text(
              "Настройки Скипетра",
               style:styleLable
              ),
              SizedBox(height: 20),
              Text(settings)
              //_buildCollapsibleText("Инвертор", invertor),
            ]
          ),
        ),
      )
    );
  } 
}