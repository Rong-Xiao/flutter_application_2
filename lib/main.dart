import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        // This is the theme of your application.
        //
        // TRY THIS: Try running your application with "flutter run". You'll see
        // the application has a purple toolbar. Then, without quitting the app,
        // try changing the seedColor in the colorScheme below to Colors.green
        // and then invoke "hot reload" (save your changes or press the "hot
        // reload" button in a Flutter-supported IDE, or press "r" if you used
        // the command line to start the app).
        //
        // Notice that the counter didn't reset back to zero; the application
        // state is not lost during the reload. To reset the state, use hot
        // restart instead.
        //
        // This works for code too, not just values: Most code changes can be
        // tested with just a hot reload.
        colorScheme: .fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const MyHomePage(),
    );
  }
}

class MyHomePage extends StatelessWidget {
  const MyHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Color.fromARGB(255, 199, 42, 3),
        elevation: 0,
        // 1. 讓中間的 title 絕對居中
        centerTitle: true,
        title: const Text(
          'MOS行動點餐',
          style: TextStyle(
            fontSize: 19,
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),

        // 2. 左側：宅配購物 (加上左邊距 10)
        leadingWidth: 100, // 給予足夠空間放文字
        leading: Padding(
          padding: const EdgeInsets.only(left: 0.0), // 離邊緣 10
          child: Center(
            child: Image.asset('assets/shopping.png', width: 60, height: 60),
          ),
        ),

        // 3. 右側：空心三點 (加上右邊距 10)
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 10.0), // 離邊緣 10
            child: IconButton(
              icon: const Icon(Icons.more_horiz_outlined, color: Colors.white),
              onPressed: () {},
            ),
          ),
        ],
      ),
      body: Column(
        children: [
          Container(
            color: Color.fromARGB(255, 211, 63, 0),
            height: 340,
            child: Column(
              children: [
                Row(
                  children: [
                    Container(
                      width: 160,
                      height: 70,
                      margin: EdgeInsets.only(top: 30, left: 30, right: 20),
                      padding: EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Row(
                        mainAxisSize: .min,
                        children: [
                          Image(
                            image: AssetImage('assets/hamburger.png'),
                            width: 40,
                            height: 40,
                          ),
                          Text('立即點餐', style: TextStyle(fontSize: 18)),
                        ],
                      ),
                    ),
                    Container(
                      width: 160,
                      height: 70,
                      margin: EdgeInsets.only(top: 30, right: 30),
                      padding: EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Row(
                        mainAxisSize: .min,
                        children: [
                          Image(
                            image: AssetImage('assets/motocycle.png'),
                            width: 40,
                            height: 40,
                          ),
                          Text('安心外送', style: TextStyle(fontSize: 18)),
                        ],
                      ),
                    ),
                  ],
                ),
                Row(
                  children: [
                    Container(
                      width: 160,
                      height: 70,
                      margin: EdgeInsets.only(top: 30, left: 30, right: 20),
                      padding: EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Row(
                        mainAxisSize: .min,
                        children: [
                          Image(
                            image: AssetImage('assets/coupon.png'),
                            width: 40,
                            height: 40,
                          ),
                          Text('會員優惠券', style: TextStyle(fontSize: 18)),
                        ],
                      ),
                    ),
                    Container(
                      width: 160,
                      height: 70,
                      margin: EdgeInsets.only(top: 30, right: 30),
                      padding: EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Row(
                        mainAxisSize: .min,
                        children: [
                          Image(
                            image: AssetImage('assets/mos.png'),
                            width: 40,
                            height: 40,
                          ),
                          Text('MOS跨店取', style: TextStyle(fontSize: 18)),
                        ],
                      ),
                    ),
                  ],
                ),
                Row(
                  children: [
                    Container(
                      width: 160,
                      height: 70,
                      margin: EdgeInsets.only(top: 30, left: 30, right: 20),
                      padding: EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Row(
                        mainAxisSize: .min,
                        children: [
                          Image(
                            image: AssetImage('assets/membership.png'),
                            width: 40,
                            height: 40,
                          ),
                          Text('會員專區', style: TextStyle(fontSize: 18)),
                        ],
                      ),
                    ),
                    Container(
                      width: 160,
                      height: 70,
                      margin: EdgeInsets.only(top: 30, right: 30),
                      padding: EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Row(
                        mainAxisSize: .min,
                        children: [
                          Image(
                            image: AssetImage('assets/card.png'),
                            width: 40,
                            height: 40,
                          ),
                          Text('摩斯卡', style: TextStyle(fontSize: 18)),
                        ],
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),

          //horiz_scroll
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: [
                Image.asset('assets/AD1.jpg', height: 150, fit: BoxFit.cover),
                Image.asset('assets/AD2.jpg', height: 150, fit: BoxFit.cover),
              ],
            ),
          ),

          //Text(MediaQuery.of(context).size.width.toString()),
          Spacer(),
          Container(
            color: Colors.white,
            height: 100,
            child: Padding(
              padding: const EdgeInsets.only(
                left: 20.0,
                right: 20.0,
                bottom: 40.0,
              ),

              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  Image(
                    image: AssetImage('assets/record.png'),
                    width: 60,
                    height: 60,
                  ),

                  Image(
                    image: AssetImage('assets/message.png'),
                    width: 60,
                    height: 60,
                  ),
                  Image(
                    image: AssetImage('assets/branch.png'),
                    width: 60,
                    height: 60,
                  ),
                ],
              ),
            ),
          ),
        ],
      ),

      backgroundColor: Color.fromARGB(255, 255, 250, 241),
    );
  }
}
