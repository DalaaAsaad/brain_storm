import 'package:brain_storm/ui/shared/shared_widget/color.dart';
import 'package:brain_storm/ui/shared/shared_widget/utiles.dart';
import 'package:flutter/material.dart';

class InputFieldView extends StatefulWidget {
  const InputFieldView({super.key});

  @override
  State<InputFieldView> createState() => _InputFieldViewState();
}

class _InputFieldViewState extends State<InputFieldView> {
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        body: ListView(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                Padding(
                  padding: EdgeInsets.all(screenWidth(40)),
                  child: Icon(
                    Icons.menu_outlined,
                    size: screenWidth(10),
                    color: AppColor.chathamsBlue,
                  ),
                ),
              ],
            ),
            Container(
              height: screenWidth(0.8),
              child: ListView.builder(
                  itemCount: 3,
                  itemBuilder: (context, index) {
                    return Container(
                      margin: EdgeInsets.all(screenWidth(40)),
                      width: screenWidth(1.1),
                      height: screenWidth(1.7),
                      decoration: BoxDecoration(
                          border: Border.all(
                              width: 2,
                              color: Color.fromARGB(255, 199, 212, 220)),
                          borderRadius: BorderRadius.only(
                              topLeft: Radius.circular(20),
                              bottomRight: Radius.circular(20))),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          Text(
                            " Solution ${index + 1} ",
                            style: TextStyle(
                                color: AppColor.chathamsBlue,
                                fontSize: screenWidth(20),
                                fontFamily: "AkayaKanadaka"),
                          ),
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                " value: ",
                                style: TextStyle(
                                  color: AppColor.chathamsBlue,
                                  fontSize: screenWidth(26.6),
                                ),
                              ),
                              Container(
                                padding: EdgeInsets.all(screenWidth(33)),
                                width: screenWidth(2),
                                height: screenWidth(3),
                                decoration: BoxDecoration(
                                    color: Color.fromARGB(94, 218, 215, 215),
                                    borderRadius: BorderRadius.only(
                                        topLeft: Radius.circular(20),
                                        bottomRight: Radius.circular(20))),
                                child: TextField(
                                  maxLines: null,
                                  decoration: InputDecoration(
                                    hintText: "value\n...",
                                    enabledBorder: OutlineInputBorder(
                                        borderRadius: BorderRadius.circular(10),
                                        borderSide: BorderSide(
                                            width: 2,
                                            color: Color.fromARGB(
                                                94, 218, 215, 215))),
                                  ),
                                ),
                              ),
                            ],
                          ),
                          Row(
                            children: [
                              Radio(
                                  value: true,
                                  groupValue: true,
                                  onChanged: (_) {}),
                              Text(
                                "a right answer",
                                style: TextStyle(
                                    color: AppColor.chathamsBlue,
                                    fontSize: screenWidth(20),
                                    fontFamily: "AkayaKanadaka"),
                              ),
                            ],
                          )
                        ],
                      ),
                    );
                  }),
            ),
            Row(
              children: [
                Container(
                  margin: EdgeInsets.all(screenWidth(26.6)),
                  decoration: BoxDecoration(
                      color: Color.fromARGB(255, 209, 209, 209),
                      borderRadius: BorderRadius.all(Radius.circular(20))),
                  child: Icon(
                    Icons.add,
                    color: Color.fromARGB(255, 122, 122, 122),
                    size: screenWidth(10),
                  ),
                ),
                Text(
                  "add another right answer ",
                  style: TextStyle(
                      color: AppColor.chathamsBlue,
                      fontSize: screenWidth(20),
                      fontFamily: "AkayaKanadaka"),
                ),
              ],
            ),
            Container(
              margin: EdgeInsetsDirectional.only(
                  bottom: screenWidth(20),
                  top: screenWidth(20),
                  start: screenWidth(6.6),
                  end: screenWidth(6.6)),
              height: screenWidth(8),
              decoration: BoxDecoration(
                  boxShadow: [
                    BoxShadow(
                        offset: Offset(2, 5),
                        blurRadius: 4.0,
                        color: Colors.grey)
                  ],
                  color: Color.fromARGB(255, 122, 193, 251),
                  border: Border.all(width: 2, color: Colors.white),
                  borderRadius: BorderRadius.circular(30)),
              child: Center(
                child: Text(
                  "Create",
                  style: TextStyle(
                      color: AppColor.black,
                      fontSize: screenWidth(13),
                      fontFamily: "AkayaKanadaka"),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
