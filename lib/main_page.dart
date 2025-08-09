import 'package:flutter/material.dart';

class MainPage extends StatefulWidget {
  const MainPage({super.key});

  @override
  State<MainPage> createState() => _MainPageState();
}

class _MainPageState extends State<MainPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ListView.builder(
        shrinkWrap: true,
        itemCount: 13,
        itemBuilder: (context, index) {
          return index == 2
              ? SizedBox(
                  height: 350,
                  child: DefaultTabController(
                    length: 3,
                    child: Column(
                      children: [
                        Container(
                          height: 40,
                          decoration: BoxDecoration(
                            border: Border.all(color: Colors.black),
                          ),
                          child: TabBar(
                            indicatorSize: TabBarIndicatorSize.tab,
                            physics: NeverScrollableScrollPhysics(),
                            isScrollable: false,
                            labelPadding: EdgeInsets.zero,
                            indicator: BoxDecoration(
                              color: Colors.red,
                              border: Border.all(color: Colors.black),
                            ),
                            labelColor: Colors.white,
                            tabs: [
                              Tab(text: "Tab 1",),
                              Tab(text: "Tab 2",),
                              Tab(text: "Tab 3",)
                            ],
                          ),
                        ),
                        Expanded(
                          child: Container(
                            color: Colors.redAccent.shade100,
                            child: const TabBarView(
                              children: [
                                Center(child: Text('TabBarView 1')),
                                Center(child: Text('TabBarView 2')),
                                Center(child: Text('TabBarView 3')),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ))
              : ListTile(
                  shape: Border(top: BorderSide(color: Colors.black)),
                  tileColor: Colors.blue.shade300,
                  title: Text("List item: №${index + 1}"),
                );
        },
      ),
    );
  }
}
