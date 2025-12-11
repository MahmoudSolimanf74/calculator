import 'package:calculator_app/logic/calc_logic.dart';
import 'package:calculator_app/ui/componant/buttons.dart';
import 'package:calculator_app/ui/componant/custom_botton.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
// تأكد تضيف المسار الصحيح لـ CalcLogic

class HomeBage extends StatefulWidget {
  final Function toggleTheme;
  const HomeBage({super.key, required this.toggleTheme});

  @override
  State<HomeBage> createState() => _HomeBageState();
}

class _HomeBageState extends State<HomeBage> {
  String displayText = "0";
  late CalcLogic logic;

  @override
  void initState() {
    super.initState();
    logic = CalcLogic(
      updateDisplay: (value) {
        setState(() {
          displayText = value; // تحديث العرض في الشاشة
        });
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.surface,
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 50),
        child: Column(
          children: [
            // شاشة العرض
            Container(
              padding: const EdgeInsets.all(20),
              alignment: Alignment.centerRight,
              child: Text(
                displayText,
                style: TextStyle(
                  fontSize: displayText.length > 10 ? 24 : 40,
                  fontWeight: FontWeight.bold,
                ),
                maxLines: 4,
                overflow: TextOverflow.ellipsis,
              ),
            ),
            Gap(20),
            Spacer(),
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                IconButton(
                  icon: Icon(Icons.brightness_6),
                  onPressed: () {
                    widget.toggleTheme();
                  },
                ),
              ],
            ),
            SizedBox(
              height:
                  MediaQuery.of(context).size.height *
                  0.63, // 60% من ارتفاع الشاشة
              child: GridView.builder(
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 4,
                  mainAxisSpacing: 10,
                  crossAxisSpacing: 10,
                  childAspectRatio: 1,
                ),
                itemCount: CalculatorButtons.buttons(context).length,
                itemBuilder: (context, index) {
                  final btn = CalculatorButtons.buttons(context)[index];
                  return CustomBotton(
                    text: btn["text"],
                    color: btn["bgColor"],
                    ontap: () {
                      logic.calculation(btn["text"]);
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
