import 'dart:io';
import 'package:brain_storm/ui/views/main_view/puzzle_create/option_view/optioncontroller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:brain_storm/ui/shared/shared_widget/color.dart';
import 'package:brain_storm/ui/shared/shared_widget/utiles.dart';

class OptionView extends StatelessWidget {
  final String title;
  final String question;
  final File? image;
  final int? community_id;

  OptionView({
    super.key,
    required this.title,
    required this.question,
    this.image, this.community_id,
  });

  @override
  Widget build(BuildContext context) {
    final OptionController controller = Get.put(OptionController(image: image));
    return SafeArea(
      child: Scaffold(
        body: Column(
          children: [
            if (image != null)
              Container(
                margin: EdgeInsets.all(screenWidth(40)),
                width: double.infinity,
                height: screenWidth(1.7),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(15),
                  child: Image.file(
                    image!,
                    fit: BoxFit.cover,
                  ),
                ),
              ),
            Expanded(
              child: ListView.builder(
                itemCount: 4,
                itemBuilder: (context, index) {
                  return Obx(
                    () => Container(
                      margin: EdgeInsets.all(screenWidth(40)),
                      padding: EdgeInsets.all(screenWidth(40)),
                      decoration: BoxDecoration(
                        border: Border.all(width: 2, color: AppColor.grey1),
                        borderRadius: BorderRadius.circular(15),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text("Solution ${index + 1}"),
                          SizedBox(height: 10),
                          TextField(
                            controller: controller.controllers[index],
                            decoration: InputDecoration(
                              hintText: "Enter value...",
                              border: OutlineInputBorder(),
                            ),
                          ),
                          Row(
                            children: [
                              Radio<int>(
                                value: index,
                                groupValue: controller.correctIndex.value,
                                onChanged: (v) =>
                                    controller.setCorrectAnswer(v!),
                              ),
                              Text("Correct Answer"),
                            ],
                          )
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
        bottomNavigationBar: Container(
          margin: EdgeInsets.all(screenWidth(26)),
          height: screenWidth(8),
          decoration: BoxDecoration(
            boxShadow: [
              BoxShadow(
                offset: Offset(2, 5),
                blurRadius: 4.0,
                color: Colors.grey,
              )
            ],
            color: AppColor.chathamsBlue,
            borderRadius: BorderRadius.circular(30),
          ),
          child: InkWell(
            onTap: () =>community_id !=null?controller.createCommunityPuzzle(title, question,community_id): controller.createPuzzle(title, question),
            child: Center(
              child: Text(
                "Create",
                style: TextStyle(
                  color: AppColor.white,
                  fontSize: screenWidth(13.3),
                  fontFamily: "AkayaKanadaka",
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
