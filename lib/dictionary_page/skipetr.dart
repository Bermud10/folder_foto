import 'package:flutter/material.dart';
import 'package:folder_foto/widgets/zoomable_image.dart';

class Skipetr extends StatefulWidget {
  const Skipetr({super.key});

  @override
  State<Skipetr> createState() => SkipetrState();
}

class SkipetrState extends State<Skipetr> {

  String setRS = """Для настройки скипетра в первую очередь необходимо установить на нем правильный:
  адрес устройства, четность и скорость передачи данных.
  Для этого необходимо нажать кнопку меню, ввести пароль (все 0), в настройках перейти в раздел интерфейсы и выбрать RS485.
  В этом разделе установить скорость и адрес в соответствии с прошивкой панели, четность чаше всего "нет"
  """;

  String setOutLine = """Для настройки отходящих линий необходимо зайти в "Конфигурация СКИ",
   перейти в раздел "Определение ТТ". В первую очередь запускаем проверку всех "ТТ", после того, как она окончена
   нажимаем "Запомнить подключенные тт".
  """;

  String setTMost = """Для включения Т-моста необходимо в перейти в раздел "Другое" в главном меню, открыть раздел "опции",
   выбрать "Т-мост".
  """;

  String skipAB = """Для настройки Скипетра АБ необходимо нажать кнопку "М", ввести пароль (Все 0), перейти в раздел "Интефейсы" 
  выбрать "RS485", поставить адрес скорость и четность в соответствии с прошивкой панели.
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


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Скипетр'),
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
              getLable("Настройка RS"),
              SizedBox(height: 8),
              Text(setRS),
              getLable("Настройка отходящих линий"),
              SizedBox(height: 8),
              Text(setOutLine),
              getLable("Настройка Т-моста"),
              SizedBox(height: 8),
              Text(setTMost),
              getLable("Настройка скипетра АБ"),
              SizedBox(height: 8),
              Text(skipAB),
            ]
          ),
        ),
      )
    );
  } 
}