import 'package:bot_toast/bot_toast.dart';
import 'package:brain_storm/core/data/models/puzzledetailresponse.dart';
import 'package:brain_storm/ui/shared/shared_widget/color.dart';
import 'package:brain_storm/ui/shared/shared_widget/utiles.dart';
import 'package:brain_storm/ui/views/optionalpuzzle/optionalpuzzleviewcontroller.dart';
import 'package:brain_storm/ui/views/main_view/main_view.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class FillPuzzleView extends StatelessWidget {
  final PuzzleWithSolutions puzzleDetail;
  FillPuzzleView({super.key, required this.puzzleDetail});
  final OptionalPuzzleViewController controller =
      Get.put(OptionalPuzzleViewController());
  final TextEditingController answerController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    controller.setPuzzleDetail(puzzleDetail);
    return SafeArea(
      child: Scaffold(
          backgroundColor: Color.fromARGB(255, 187, 224, 255),
          body: Container(
            margin: EdgeInsetsDirectional.only(
                top: screenWidth(8),
                bottom: screenWidth(8),
                start: screenWidth(20)),
            padding: EdgeInsets.all(screenWidth(20)),
            height: screenWidth(0.5),
            width: screenWidth(1.1),
            decoration: BoxDecoration(
                border: Border.all(color: AppColor.grey1, width: 2),
                borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(25),
                    bottomRight: Radius.circular(25)),
                color: Color.fromARGB(255, 202, 224, 242),
                boxShadow: [
                  BoxShadow(
                      offset: Offset(2, 5), blurRadius: 4.0, color: Colors.grey)
                ]),
            child: ListView(
              children: [
                Text(
                  puzzleDetail.puzzle.question,
                  style: TextStyle(
                    color: AppColor.chathamsBlue,
                    fontSize: screenWidth(18),
                    fontFamily: "AkayaKanadaka",
                  ),
                ),
                Container(
                  margin: EdgeInsets.all(screenWidth(50)),
                  width: screenWidth(1.14),
                  height: screenWidth(1.9),
                  decoration: BoxDecoration(
                    color: Color.fromARGB(94, 231, 228, 228),
                    border: Border.all(width: 2, color: AppColor.grey1),
                    borderRadius: const BorderRadius.only(
                      topLeft: Radius.circular(20),
                      bottomRight: Radius.circular(20),
                    ),
                  ),
                  child: Image.asset("${puzzleDetail.puzzle.imageUrl}"),
                ),
                SizedBox(
                  height: 100,
                ),
                Text(
                  "Please Enter Your Answer",
                  style: TextStyle(
                    color: AppColor.chathamsBlue,
                    fontSize: screenWidth(18),
                    fontFamily: "AkayaKanadaka",
                  ),
                ),
                Container(
                  padding: EdgeInsetsDirectional.only(
                    // start: screenWidth(8),
                    end: screenWidth(40),
                  ),
                  child: TextField(
                    controller: answerController,
                    decoration: InputDecoration(
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                        borderSide: const BorderSide(
                          width: 2,
                          color: Color.fromARGB(255, 86, 127, 153),
                        ),
                      ),
                    ),
                  ),
                ),
                SizedBox(
                  height: 50,
                ),
                InkWell(
                  onTap: () {
                    // controller.selectAnswer(answerController.text);
                    // controller.checkAnswer();
                    if (controller.result.value == "win") {
                      BotToast.showText(text: "your win");
                    } else {
                      BotToast.showText(text: "your win");
                    }
                  },
                  child: Container(
                    margin: EdgeInsetsDirectional.only(
                      bottom: screenWidth(30),
                      top: screenWidth(30),
                      start: screenWidth(5),
                      end: screenWidth(5),
                    ),
                    height: screenWidth(9),
                    decoration: BoxDecoration(
                      boxShadow: const [
                        BoxShadow(
                          offset: Offset(2, 5),
                          blurRadius: 4.0,
                          color: Colors.grey,
                        )
                      ],
                      color: const Color.fromARGB(255, 76, 167, 240),
                      border: Border.all(width: 2, color: Colors.white),
                      borderRadius: BorderRadius.circular(30),
                    ),
                    child: InkWell(
                      onTap: () {
                        Get.to(MainView());
                      },
                      child: Center(
                        child: Text(
                          "check",
                          style: TextStyle(
                            color: AppColor.black,
                            fontSize: screenWidth(14),
                            fontFamily: "AkayaKanadaka",
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          )),
    );
  }
}

class ContainerOption extends StatelessWidget {
  final String letterOfOption;
  final String option;
  final Function function;
  const ContainerOption(
      {super.key,
      required this.letterOfOption,
      required this.option,
      required this.function});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () => function(),
      child: Container(
        height: screenWidth(6),
        decoration: BoxDecoration(
          color: Color.fromARGB(94, 231, 228, 228),
          border: Border.all(width: 3, color: AppColor.AeroBlue3),
          borderRadius: const BorderRadius.all(Radius.circular(40)),
        ),
        child: Row(
          children: [
            SizedBox(
              width: screenWidth(40),
            ),
            Container(
              height: screenWidth(7.3),
              width: screenWidth(7.3),
              decoration: BoxDecoration(
                color: AppColor.AeroBlue3,
                borderRadius: const BorderRadius.all(Radius.circular(40)),
              ),
              child: Center(
                  child: Text(letterOfOption,
                      style: TextStyle(
                          color: AppColor.white, fontSize: screenWidth(10)))),
            ),
            SizedBox(
              width: screenWidth(20),
            ),
            Text(option,
                style: TextStyle(
                    color: AppColor.AeroBlue3, fontSize: screenWidth(13)))
          ],
        ),
      ),
    );
  }
}
