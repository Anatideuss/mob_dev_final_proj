import 'package:flutter/material.dart';
import 'dashboard_screens/borrow.dart';
import 'dashboard_screens/send.dart';
import 'dashboard_screens/load.dart';
import 'dashboard_screens/transfer.dart';
import 'dashboard_screens/ajinvest.dart';
import 'dashboard_screens/rewards.dart';
import 'dashboard_screens/deposit.dart';
import 'navbar/profile.dart';
import 'navbar/transaction_history.dart';

void main() {
  runApp(MaterialApp(debugShowCheckedModeBanner: false, home: MyWidget()));
}

class MyWidget extends StatefulWidget {
  const MyWidget({super.key});

  @override
  State<MyWidget> createState() => _MyWidgetState();
}

class _MyWidgetState extends State<MyWidget> {
  int _selectedIndex = 0;
  double _balance = 0;
  final Map<String, double> _borrowedByProvider = {
    'AjiLoan': 0,
    'LoanCheetah': 0,
    'Leave me a Loan': 0,
  };

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        title: Row(
          children: [
            Image.asset('images/koalalogo.png', width: 35, height: 35),
            SizedBox(width: 5),
            Text(
              'AjiCash',
              style: TextStyle(
                fontFamily: 'Montserrat',
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),

        backgroundColor: Colors.blueGrey.shade300,
      ),
      body: Padding(
        padding: EdgeInsets.all(15),

        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: double.infinity,
              height: 150,
              decoration: BoxDecoration(
                color: Colors.blueGrey.shade500,
                borderRadius: BorderRadius.circular(15),
              ),
              child: Padding(
                padding: EdgeInsets.all(15),
                child: Row(
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Your AjiCash Balance:',
                          style: TextStyle(
                            fontFamily: 'Montserrat',
                            fontSize: 30,
                          ),
                        ),

                        Text(
                          "\$${_balance.toStringAsFixed(2)}",
                          style: TextStyle(
                            fontSize: 50,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                    SizedBox(width: 860),
                    SizedBox(
                      width: 235,
                      height: 60,
                      child: ElevatedButton(
                        onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const Deposit())),
                        style: ElevatedButton.styleFrom(
                          shape: RoundedRectangleBorder(
                            side: BorderSide(
                              color: Colors.blueGrey.shade800,
                              width: 2,
                            ),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          backgroundColor: Colors.blueGrey.shade600,
                        ),
                        child: Text(
                          'Deposit',
                          style: TextStyle(
                            color: Colors.blueGrey.shade200,
                            fontFamily: 'Montserrat',
                            fontSize: 30,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            SizedBox(height: 20),
            Expanded(
              child: SingleChildScrollView(
                padding: EdgeInsets.all(5),
                physics: BouncingScrollPhysics(
                  decelerationRate: ScrollDecelerationRate.normal,
                ),
                child: Column(
                  children: [
                    Center(
                      child: SizedBox(
                        width: 700,
                        child: Column(
                          children: [
                            Row(
                              children: [
                                Expanded(
                                  child: SizedBox(
                                    height: 120,
                                    child: ElevatedButton(
                                      style: ElevatedButton.styleFrom(
                                        backgroundColor: Colors.transparent,
                                        shadowColor: Colors.transparent,
                                        shape: RoundedRectangleBorder(
                                          borderRadius: BorderRadius.circular(
                                            12,
                                          ),
                                          side: BorderSide(
                                            color: Colors.blueGrey.shade300,
                                          ),
                                        ),
                                      ),
                                      onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const Send())),
                                      child: Column(
                                        mainAxisSize: MainAxisSize.min,
                                        children: [
                                          Icon(
                                            Icons.send,
                                            size: 55,
                                            color: Colors.blueGrey.shade300,
                                          ),
                                          SizedBox(height: 5),
                                          Text(
                                            'Send',
                                            style: TextStyle(
                                              color: Colors.blueGrey.shade300,
                                              fontFamily: 'Montserrat',
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                ),
                                SizedBox(width: 170),
                                Expanded(
                                  child: SizedBox(
                                    height: 120,
                                    child: ElevatedButton(
                                      style: ElevatedButton.styleFrom(
                                        backgroundColor: Colors.transparent,
                                        shadowColor: Colors.transparent,
                                        shape: RoundedRectangleBorder(
                                          borderRadius: BorderRadius.circular(
                                            12,
                                          ),
                                          side: BorderSide(
                                            color: Colors.blueGrey.shade300,
                                          ),
                                        ),
                                      ),
                                      onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const Load())),
                                      child: Column(
                                        mainAxisSize: MainAxisSize.min,
                                        children: [
                                          Icon(
                                            Icons.phone_android,
                                            size: 55,
                                            color: Colors.blueGrey.shade300,
                                          ),
                                          SizedBox(height: 5),
                                          Text(
                                            'Load',
                                            style: TextStyle(
                                              color: Colors.blueGrey.shade300,
                                              fontFamily: 'Montserrat',
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                ),
                                SizedBox(width: 170),
                                Expanded(
                                  child: SizedBox(
                                    height: 120,
                                    child: ElevatedButton(
                                      style: ElevatedButton.styleFrom(
                                        backgroundColor: Colors.transparent,
                                        shadowColor: Colors.transparent,
                                        shape: RoundedRectangleBorder(
                                          borderRadius: BorderRadius.circular(
                                            12,
                                          ),
                                          side: BorderSide(
                                            color: Colors.blueGrey.shade300,
                                          ),
                                        ),
                                      ),
                                      onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const Transfer())),
                                      child: Column(
                                        mainAxisSize: MainAxisSize.min,
                                        children: [
                                          Icon(
                                            Icons.swap_horiz,
                                            size: 55,
                                            color: Colors.blueGrey.shade300,
                                          ),
                                          SizedBox(height: 5),
                                          Text(
                                            'Transfer',
                                            style: TextStyle(
                                              color: Colors.blueGrey.shade300,
                                              fontFamily: 'Montserrat',
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 60),
                            Row(
                              children: [
                                Expanded(
                                  child: SizedBox(
                                    height: 120,
                                    child: ElevatedButton(
                                      style: ElevatedButton.styleFrom(
                                        backgroundColor: Colors.transparent,
                                        shadowColor: Colors.transparent,
                                        shape: RoundedRectangleBorder(
                                          borderRadius: BorderRadius.circular(
                                            12,
                                          ),
                                          side: BorderSide(
                                            color: Colors.blueGrey.shade300,
                                          ),
                                        ),
                                      ),
                                      onPressed: () {
                                        Navigator.push(
                                          context,
                                          MaterialPageRoute(
                                            builder: (context) => Borrow(
                                              borrowedByProvider: _borrowedByProvider,
                                              onLoanConfirmed: (provider, amount) {
                                                setState(() {
                                                  _balance += amount;
                                                  _borrowedByProvider[provider] =
                                                      (_borrowedByProvider[provider] ?? 0) + amount;
                                                });
                                              },
                                            ),
                                          ),
                                        );
                                      },
                                      child: Column(
                                        mainAxisSize: MainAxisSize.min,
                                        children: [
                                          Icon(
                                            Icons.account_balance,
                                            size: 55,
                                            color: Colors.blueGrey.shade300,
                                          ),
                                          SizedBox(height: 5),
                                          Text(
                                            'Borrow',
                                            style: TextStyle(
                                              color: Colors.blueGrey.shade300,
                                              fontFamily: 'Montserrat',
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                ),
                                SizedBox(width: 170),
                                Expanded(
                                  child: SizedBox(
                                    height: 120,
                                    child: ElevatedButton(
                                      style: ElevatedButton.styleFrom(
                                        backgroundColor: Colors.transparent,
                                        shadowColor: Colors.transparent,
                                        shape: RoundedRectangleBorder(
                                          borderRadius: BorderRadius.circular(
                                            12,
                                          ),
                                          side: BorderSide(
                                            color: Colors.blueGrey.shade300,
                                          ),
                                        ),
                                      ),
                                      onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const AjInvest())),
                                      child: Column(
                                        mainAxisSize: MainAxisSize.min,
                                        children: [
                                          Icon(
                                            Icons.trending_up,
                                            size: 55,
                                            color: Colors.blueGrey.shade300,
                                          ),
                                          SizedBox(height: 5),
                                          Text(
                                            'AjInvest',
                                            style: TextStyle(
                                              color: Colors.blueGrey.shade300,
                                              fontFamily: 'Montserrat',
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                ),
                                SizedBox(width: 170),
                                Expanded(
                                  child: SizedBox(
                                    height: 120,
                                    child: ElevatedButton(
                                      style: ElevatedButton.styleFrom(
                                        backgroundColor: Colors.transparent,
                                        shadowColor: Colors.transparent,
                                        shape: RoundedRectangleBorder(
                                          borderRadius: BorderRadius.circular(
                                            12,
                                          ),
                                          side: BorderSide(
                                            color: Colors.blueGrey.shade300,
                                          ),
                                        ),
                                      ),
                                      onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const Rewards())),
                                      child: Column(
                                        mainAxisSize: MainAxisSize.min,
                                        children: [
                                          Icon(
                                            Icons.card_giftcard,
                                            size: 55,
                                            color: Colors.blueGrey.shade300,
                                          ),
                                          SizedBox(height: 5),
                                          Text(
                                            'Rewards',
                                            style: TextStyle(
                                              color: Colors.blueGrey.shade300,
                                              fontFamily: 'Montserrat',
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                    SizedBox(height: 120),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        Container(
                          width: 900,
                          height: 450,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(20),
                            border: Border.all(
                              color: Colors.blueGrey.shade300,
                              width: 3,
                            ),
                          ),
                          child: Padding(
                            padding: EdgeInsets.all(10),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text(
                                  'About',
                                  style: TextStyle(
                                    fontSize: 35,
                                    fontFamily: 'Montserrat',
                                    color: Colors.blueGrey.shade300,
                                  ),
                                  textAlign: TextAlign.center,
                                ),
                                SizedBox(height: 13),
                                Text(
                                  'AjiCash is a convenient e-wallet designed to make everyday money tasks '
                                  'simple and accessible. Check your balance, send money to others, transfer '
                                  'funds, and buy mobile load from one dashboard. You can also explore '
                                  'borrowing options, investment features, and rewards. AjiCash helps you keep '
                                  'track of your money and access useful financial services in one place.',
                                  style: TextStyle(
                                    fontSize: 28,
                                    color: Colors.blueGrey.shade300,
                                  ),
                                  textAlign: TextAlign.center,
                                ),
                              ],
                            ),
                          ),
                        ),
                        SizedBox(width: 100),
                        Image.asset(
                          'images/koala.png',
                          width: 350,
                          height: 350,
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: NavigationBarTheme(
        data: NavigationBarThemeData(
          labelTextStyle: WidgetStatePropertyAll(
            TextStyle(
              fontFamily: 'Montserrat',
              color: Colors.blueGrey.shade500,
            ),
          ),
        ),
        child: Container(
          decoration: BoxDecoration(
            border: Border(
              top: BorderSide(color: Colors.blueGrey.shade500, width: 2),
            ),
          ),
          child: NavigationBar(
            backgroundColor: Colors.transparent,
            shadowColor: Colors.transparent,
            indicatorColor: Colors.blueGrey.shade100,
            indicatorShape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            selectedIndex: _selectedIndex,
            onDestinationSelected: (index) {
              if (index == 1) {
                Navigator.push(context, MaterialPageRoute(builder: (_) => const TransactionHistory()));
              } else if (index == 2) {
                Navigator.push(context, MaterialPageRoute(builder: (_) => const Profile()));
              } else {
                setState(() => _selectedIndex = 0);
              }
            },
            destinations: [
              NavigationDestination(icon: Icon(Icons.home), label: 'Home'),
              NavigationDestination(
                icon: Icon(Icons.history),
                label: 'Transaction History',
              ),
              NavigationDestination(
                icon: Icon(Icons.person_3),
                label: 'Profile',
              ),
            ],
          ),
        ),
      ),
    );
  }
}
