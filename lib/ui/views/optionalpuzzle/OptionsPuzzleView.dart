import 'package:brain_storm/core/data/models/puzzledetailresponse.dart';
import 'package:brain_storm/ui/shared/shared_widget/color.dart';
import 'package:brain_storm/ui/shared/shared_widget/utiles.dart';
import 'package:brain_storm/ui/views/optionalpuzzle/optionalpuzzleviewcontroller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class OptionPuzzleView extends StatelessWidget {
  final PuzzleWithSolutions puzzleDetail;
  OptionPuzzleView({
    super.key,
    required this.puzzleDetail,
  });

  final OptionalPuzzleViewController controller =
      Get.put(OptionalPuzzleViewController());
  static const letters = ['A', 'B', 'C', 'D'];

  @override
  Widget build(BuildContext context) {
    controller.number1.value = puzzleDetail.puzzle.votesUp;
    controller.number2.value = puzzleDetail.puzzle.votesDown;
    return SafeArea(
      child: Scaffold(
        backgroundColor: AppColor.AeroBlue2,
        body: Stack(
          children: [
            Padding(
              padding: EdgeInsetsDirectional.only(start: screenWidth(20)),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        "Level: ${controller.levelGame(puzzleDetail.puzzle.level)}",
                        style: TextStyle(
                          color: AppColor.chathamsBlue,
                          fontWeight: FontWeight.w600,
                          fontSize: screenWidth(20),
                        ),
                      ),
                      Column(
                        children: [
                          Row(
                            children: [
                              Obx(() => Text(
                                    "${controller.number1}",
                                    style: TextStyle(fontSize: screenWidth(20)),
                                  )),
                              const SizedBox(width: 10),
                              InkWell(
                                onTap: () => controller
                                    .increaseVote(puzzleDetail.puzzle.id),
                                child: const Icon(
                                  Icons.arrow_drop_up,
                                  size: 50,
                                  color: Colors.blue,
                                ),
                              ),
                            ],
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.end,
                            children: [
                              Obx(() => Text(
                                    "${controller.number2}",
                                    style: TextStyle(fontSize: screenWidth(20)),
                                  )),
                              SizedBox(width: screenWidth(40)),
                              InkWell(
                                onTap: () => controller
                                    .decreaseVote(puzzleDetail.puzzle.id),
                                child: Icon(
                                  Icons.arrow_drop_down,
                                  size: screenWidth(8),
                                  color: Colors.red,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ],
                  ),
                ],
              ),
            ),
            Container(
              margin: EdgeInsetsDirectional.only(
                top: screenWidth(4),
                bottom: screenWidth(25),
                start: screenWidth(20),
              ),
              padding: EdgeInsets.all(screenWidth(20)),
              height: screenWidth(0.5),
              width: screenWidth(1.1),
              decoration: BoxDecoration(
                border: Border.all(color: AppColor.grey1, width: 2),
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(25),
                  bottomRight: Radius.circular(25),
                ),
                color: Color.fromARGB(255, 229, 254, 244),
                boxShadow: [
                  BoxShadow(
                      offset: Offset(2, 5), blurRadius: 4.0, color: Colors.grey)
                ],
              ),
              child: Expanded(
                child: ListView(
                  // crossAxisAlignment: CrossAxisAlignment.start,
                  // mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            puzzleDetail.puzzle.question,
                            softWrap: true,
                            overflow: TextOverflow.visible,
                            style: TextStyle(
                              color: AppColor.chathamsBlue,
                              fontSize: screenWidth(15),
                              fontFamily: "AkayaKanadaka",
                            ),
                          ),
                        ),
                      ],
                    ),
                    Container(
                      margin: EdgeInsets.all(screenWidth(50)),
                      width: screenWidth(1.5),
                      height: screenWidth(2),
                      decoration: BoxDecoration(
                        image: DecorationImage(
                          image: NetworkImage(
                              "https://b3207367e97d.ngrok-free.app${puzzleDetail.puzzle.imageUrl}"),
                          fit: BoxFit.cover,
                        ),
                        color: Color.fromARGB(94, 231, 228, 228),
                        border: Border.all(width: 2, color: AppColor.grey1),
                        borderRadius: const BorderRadius.only(
                          topLeft: Radius.circular(20),
                          bottomRight: Radius.circular(20),
                        ),
                      ),
                    ),
                    ...puzzleDetail.solutions.map((solution) {
                      final index = puzzleDetail.solutions.indexOf(solution);

                      return Obx(() {
                        bool isSelected =
                            controller.selectedSolutionId.value == solution.id;
                        bool isCorrect = controller.result.value == "win" &&
                            controller.selectedSolutionId.value == solution.id;
                        bool isWrong = controller.result.value == "lose" &&
                            controller.selectedSolutionId.value == solution.id;

                        return ContainerOption(
                          letterOfOption: letters[index],
                          option: solution.value,
                          isSelected: isSelected,
                          isCorrect: isCorrect,
                          isWrong: isWrong,
                          function: () {
                            controller.selectAnswer(
                                solution.value, solution.id);
                          },
                        );
                      });
                    }).toList(),
                    Container(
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
                        color: AppColor.AeroBlue3,
                        border: Border.all(width: 2, color: Colors.white),
                        borderRadius: BorderRadius.circular(30),
                      ),
                      child: InkWell(
                        onTap: () {
                          controller.checkAnswer(puzzleDetail.puzzle.id);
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
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class ContainerOption extends StatelessWidget {
  final String letterOfOption;
  final String option;
  final Function function;
  final bool isSelected;
  final bool isCorrect;
  final bool isWrong;
  const ContainerOption({
    super.key,
    required this.letterOfOption,
    required this.option,
    required this.function,
    this.isSelected = false,
    this.isCorrect = false,
    this.isWrong = false,
  });

  @override
  Widget build(BuildContext context) {
    Color bgColor = Color.fromARGB(94, 231, 228, 228);

    if (isSelected) bgColor = Colors.blue.shade200;
    if (isCorrect) bgColor = Colors.green.shade400;
    if (isWrong) bgColor = Colors.red.shade400;

    return InkWell(
      onTap: () => function(),
      child: Container(
        margin: EdgeInsetsDirectional.only(bottom: screenWidth(40)),
        height: screenWidth(6.5),
        decoration: BoxDecoration(
          color: bgColor,
          border: Border.all(width: 3, color: AppColor.AeroBlue3),
          borderRadius: const BorderRadius.all(Radius.circular(40)),
        ),
        child: Row(
          children: [
            SizedBox(width: screenWidth(40)),
            Container(
              height: screenWidth(8),
              width: screenWidth(8),
              decoration: BoxDecoration(
                color: AppColor.AeroBlue3,
                borderRadius: const BorderRadius.all(Radius.circular(40)),
              ),
              child: Center(
                child: Text(letterOfOption,
                    style: TextStyle(
                        color: AppColor.white, fontSize: screenWidth(12))),
              ),
            ),
            SizedBox(width: screenWidth(20)),
            Text(option,
                style: TextStyle(
                    color: AppColor.AeroBlue3, fontSize: screenWidth(13)))
          ],
        ),
      ),
    );
  }
}
