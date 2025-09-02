import 'package:flutter/material.dart';
import 'package:perplexity_clone/services/chat_web_service.dart';
import 'package:perplexity_clone/theme/colors.dart';
import 'package:perplexity_clone/widget/search_section.dart';
import 'package:perplexity_clone/widget/side_bar.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    ChatWebService().connect();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          title: const Text('Home Page'),
        ),
        body: Row(
          children: [
            //side Nav
            SideBar(),
            Expanded(
              child: Column(
                children: [
                  //search
                  Expanded(
                    child: SearchSection(),
                  ),
                  // StreamBuilder(
                  //     stream: ChatWebService().contentStream,
                  //     builder: (context, snapshot) {
                  //       if (snapshot.connectionState ==
                  //           ConnectionState.waiting) {
                  //         return const Center(
                  //           child: CircularProgressIndicator(),
                  //         );
                  //       }
                  //       fullResponse += snapshot.data?['data'] ?? "";
                  //       return Text(fullResponse);
                  //     }),
                  //footer
                  Column(
                    children: [
                      Container(
                        padding: EdgeInsets.symmetric(vertical: 16),
                        child: Wrap(
                          alignment: WrapAlignment.center,
                          children: [
                            Padding(
                              padding: EdgeInsets.symmetric(horizontal: 12),
                              child: Text(
                                "Pro",
                                style: TextStyle(
                                    fontSize: 14, color: AppColors.footerGrey),
                              ),
                            ),
                            Padding(
                              padding: EdgeInsets.symmetric(horizontal: 12),
                              child: Text(
                                "Enterprise",
                                style: TextStyle(
                                    fontSize: 14, color: AppColors.footerGrey),
                              ),
                            ),
                            Padding(
                              padding: EdgeInsets.symmetric(horizontal: 12),
                              child: Text("Store",
                                  style: TextStyle(
                                      fontSize: 14,
                                      color: AppColors.footerGrey)),
                            ),
                            Padding(
                              padding: EdgeInsets.symmetric(horizontal: 12),
                              child: Text("Blog",
                                  style: TextStyle(
                                      fontSize: 14,
                                      color: AppColors.footerGrey)),
                            ),
                            Padding(
                              padding: EdgeInsets.symmetric(horizontal: 12),
                              child: Text("English(English)",
                                  style: TextStyle(
                                      fontSize: 14,
                                      color: AppColors.footerGrey)),
                            ),
                          ],
                        ),
                      ),
                      Container(
                        height: 50,
                        color: Colors.transparent,
                        child: Center(
                          child: Text(
                            "© 2024 Perplexity AI",
                            style: TextStyle(
                                fontSize: 14, fontWeight: FontWeight.w300),
                          ),
                        ),
                      ),
                    ],
                  )
                ],
              ),
            ),
          ],
        ));
  }
}
