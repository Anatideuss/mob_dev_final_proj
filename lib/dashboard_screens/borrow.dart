import 'package:flutter/material.dart';

void main() {
  runApp(MaterialApp(debugShowCheckedModeBanner: false, home: Borrow()));
}

class Borrow extends StatefulWidget {
  const Borrow({super.key, this.borrowedByProvider = const {}, this.onLoanConfirmed});

  final Map<String, double> borrowedByProvider;
  final void Function(String provider, double amount)? onLoanConfirmed;

  @override
  State<Borrow> createState() => _BorrowState();
}

class _BorrowState extends State<Borrow> {
  final _emailController = TextEditingController();
  final _amountController = TextEditingController();

  void _confirmLoan(BuildContext dialogContext, String provider) {
    final email = _emailController.text.trim();
    final amountText = _amountController.text.trim().replaceAll(',', '');
    final amount = double.tryParse(amountText);
    final validGmail = RegExp(r'^[A-Za-z0-9._%+-]+@gmail\.com$').hasMatch(email);
    final alreadyBorrowed = widget.borrowedByProvider[provider] ?? 0;
    final remainingLimit = 50000 - alreadyBorrowed;

    String? error;
    if (!validGmail) {
      error = 'Enter a valid Gmail address.';
    } else if (amount == null || amount <= 0) {
      error = 'Enter a valid amount greater than 0.';
    } else if (amount > remainingLimit) {
      error = 'This provider has only ${remainingLimit.toStringAsFixed(2)} remaining.';
    }

    final messenger = ScaffoldMessenger.of(context);
    if (error != null) {
      messenger
        ..hideCurrentSnackBar()
        ..showSnackBar(SnackBar(content: Text(error)));
      return;
    }

    widget.onLoanConfirmed?.call(provider, amount!);
    Navigator.pop(dialogContext);
    messenger
      ..hideCurrentSnackBar()
      ..showSnackBar(
        const SnackBar(
          content: Text('check your gmail for loan payment deadline and details'),
          duration: Duration(seconds: 5),
        ),
      );
  }

  @override
  void dispose() {
    _emailController.dispose();
    _amountController.dispose();
    super.dispose();
  }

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
              'Borrow',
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
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              "Default",
              style: TextStyle(
                color: Colors.blueGrey.shade300,
                fontFamily: 'Montserrat',
              ),
            ),
            SizedBox(height: 5),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(15),
                ),
                backgroundColor: Colors.blueGrey.shade200,
              ),
              onPressed: () {
                _emailController.clear();
                _amountController.clear();
                showDialog(
                  context: context,
                  builder:
                      (context) => AlertDialog(
                        title: Text(
                          'Loan Money',
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            fontFamily: 'Montserrat',
                          ),
                        ),
                        contentPadding: EdgeInsets.all(5),
                        backgroundColor: Colors.blueGrey.shade500,
                        content: SizedBox(
                          width: 555,
                          height: 305,
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,

                            children: [
                              Text(
                                'Email',
                                style: TextStyle(
                                  color: Colors.blueGrey.shade100,
                                  fontFamily: 'Montserrat',
                                ),
                              ),
                              SizedBox(height: 3),
                              SizedBox(
                                width: 450,
                                child: TextField(
                                  controller: _emailController,
                                  style: TextStyle(
                                    color: Colors.blueGrey.shade100,
                                  ),
                                  cursorColor: Colors.blueGrey.shade200,
                                  decoration: InputDecoration(
                                    enabledBorder: InputBorder.none,
                                    focusedBorder: InputBorder.none,
                                    hintText: 'Enter your email',
                                    hintStyle: TextStyle(
                                      color: Colors.blueGrey.shade400,
                                    ),
                                    filled: true,
                                    fillColor: Colors.blueGrey.shade700,
                                    focusColor: Colors.grey.shade500,
                                  ),
                                ),
                              ),
                              SizedBox(height: 20),
                              SizedBox(width: 300),
                              Text(
                                'Amount',
                                style: TextStyle(
                                  color: Colors.blueGrey.shade100,
                                  fontFamily: 'Montserrat',
                                ),
                              ),
                              SizedBox(height: 3),
                              SizedBox(
                                width: 450,
                                child: TextField(
                                  controller: _amountController,
                                  style: TextStyle(
                                    color: Colors.blueGrey.shade100,
                                  ),
                                  cursorColor: Colors.blueGrey.shade200,
                                  decoration: InputDecoration(
                                    enabledBorder: InputBorder.none,
                                    focusedBorder: InputBorder.none,
                                    hintText: '0.00',
                                    hintStyle: TextStyle(
                                      color: Colors.blueGrey.shade400,
                                      fontSize: 17,
                                    ),
                                    filled: true,
                                    fillColor: Colors.blueGrey.shade700,
                                    focusColor: Colors.grey.shade500,
                                  ),
                                ),
                              ),
                              SizedBox(height: 25),
                              SizedBox(
                                width: 155,
                                height: 50,
                                child: ElevatedButton(
                                  style: ElevatedButton.styleFrom(),
                                  onPressed: () => _confirmLoan(context, 'AjiLoan'),
                                  child: Text(
                                    'Confirm',
                                    style: TextStyle(
                                      fontFamily: 'Montserrat',
                                      fontWeight: FontWeight.bold,
                                      fontSize: 20,
                                      color: Colors.blueGrey.shade800,
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                );
              },
              child: SizedBox(
                width: double.infinity,
                height: 100,
                child: Row(
                  children: [
                    Image.asset('images/koalalogo.png', width: 75, height: 75),
                    SizedBox(width: 20),
                    Text(
                      'AjiLoan',
                      style: TextStyle(
                        fontFamily: 'Montserrat',
                        color: Colors.black,
                        fontSize: 50,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            SizedBox(height: 40),
            Text(
              "Supported Loan Apps",
              style: TextStyle(
                color: Colors.blueGrey.shade300,
                fontFamily: 'Montserrat',
              ),
            ),
            SizedBox(height: 5),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(15),
                ),
                backgroundColor: Colors.blueGrey.shade200,
              ),
              onPressed: () {
                _emailController.clear();
                _amountController.clear();
                showDialog(
                  context: context,
                  builder:
                      (context) => AlertDialog(
                        title: Row(
                          children: [
                            Image.asset(
                              'images/cheetah.png',
                              width: 52,
                              height: 52,
                            ),
                            SizedBox(width: 10),
                            Text(
                              'Loan Money',
                              style: TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                                fontFamily: 'FasterOne',
                                letterSpacing: 5,
                              ),
                            ),
                          ],
                        ),

                        contentPadding: EdgeInsets.all(5),
                        backgroundColor: Colors.blueGrey.shade500,
                        content: SizedBox(
                          width: 555,
                          height: 305,
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,

                            children: [
                              Text(
                                'Email',
                                style: TextStyle(
                                  color: Colors.blueGrey.shade100,
                                  fontFamily: 'Montserrat',
                                ),
                              ),
                              SizedBox(height: 3),
                              SizedBox(
                                width: 450,
                                child: TextField(
                                  controller: _emailController,
                                  style: TextStyle(
                                    color: Colors.blueGrey.shade100,
                                  ),
                                  cursorColor: Colors.blueGrey.shade200,
                                  decoration: InputDecoration(
                                    enabledBorder: InputBorder.none,
                                    focusedBorder: InputBorder.none,
                                    hintText: 'Enter your email',
                                    hintStyle: TextStyle(
                                      color: Colors.blueGrey.shade400,
                                    ),
                                    filled: true,
                                    fillColor: Colors.blueGrey.shade700,
                                    focusColor: Colors.grey.shade500,
                                  ),
                                ),
                              ),
                              SizedBox(height: 20),
                              SizedBox(width: 300),
                              Text(
                                'Amount',
                                style: TextStyle(
                                  color: Colors.blueGrey.shade100,
                                  fontFamily: 'Montserrat',
                                ),
                              ),
                              SizedBox(height: 3),
                              SizedBox(
                                width: 450,
                                child: TextField(
                                  controller: _amountController,
                                  style: TextStyle(
                                    color: Colors.blueGrey.shade100,
                                  ),
                                  cursorColor: Colors.blueGrey.shade200,
                                  decoration: InputDecoration(
                                    enabledBorder: InputBorder.none,
                                    focusedBorder: InputBorder.none,
                                    hintText: '0.00',
                                    hintStyle: TextStyle(
                                      color: Colors.blueGrey.shade400,
                                      fontSize: 17,
                                    ),
                                    filled: true,
                                    fillColor: Colors.blueGrey.shade700,
                                    focusColor: Colors.grey.shade500,
                                  ),
                                ),
                              ),
                              SizedBox(height: 25),
                              SizedBox(
                                width: 155,
                                height: 50,
                                child: ElevatedButton(
                                  style: ElevatedButton.styleFrom(),
                                  onPressed: () => _confirmLoan(context, 'LoanCheetah'),
                                  child: Text(
                                    'Confirm',
                                    style: TextStyle(
                                      fontFamily: 'Montserrat',
                                      fontWeight: FontWeight.bold,
                                      fontSize: 20,
                                      color: Colors.blueGrey.shade800,
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                );
              },
              child: SizedBox(
                width: double.infinity,
                height: 100,
                child: Row(
                  children: [
                    Image.asset('images/cheetah.png', width: 85, height: 85),
                    SizedBox(width: 20),
                    Text(
                      'LoanCheetah',
                      style: TextStyle(
                        fontFamily: 'FasterOne',
                        color: Colors.black,
                        fontSize: 50,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            SizedBox(height: 5),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(15),
                ),
                backgroundColor: Colors.blueGrey.shade200,
              ),
              onPressed: () {
                _emailController.clear();
                _amountController.clear();
                showDialog(
                  context: context,
                  builder:
                      (context) => AlertDialog(
                        title: Row(
                          children: [
                            Image.asset(
                              'images/sit.png',
                              width: 32,
                              height: 32,
                            ),
                            SizedBox(width: 5),
                            Text(
                              'Loan Money',
                              style: TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                                fontFamily: 'DMSerifDisplay',
                              ),
                            ),
                          ],
                        ),

                        contentPadding: EdgeInsets.all(5),
                        backgroundColor: Colors.blueGrey.shade500,
                        content: SizedBox(
                          width: 555,
                          height: 305,
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,

                            children: [
                              Text(
                                'Email',
                                style: TextStyle(
                                  color: Colors.blueGrey.shade100,
                                  fontFamily: 'Montserrat',
                                ),
                              ),
                              SizedBox(height: 3),
                              SizedBox(
                                width: 450,
                                child: TextField(
                                  controller: _emailController,
                                  style: TextStyle(
                                    color: Colors.blueGrey.shade100,
                                  ),
                                  cursorColor: Colors.blueGrey.shade200,
                                  decoration: InputDecoration(
                                    enabledBorder: InputBorder.none,
                                    focusedBorder: InputBorder.none,
                                    hintText: 'Enter your email',
                                    hintStyle: TextStyle(
                                      color: Colors.blueGrey.shade400,
                                    ),
                                    filled: true,
                                    fillColor: Colors.blueGrey.shade700,
                                    focusColor: Colors.grey.shade500,
                                  ),
                                ),
                              ),
                              SizedBox(height: 20),
                              SizedBox(width: 300),
                              Text(
                                'Amount',
                                style: TextStyle(
                                  color: Colors.blueGrey.shade100,
                                  fontFamily: 'Montserrat',
                                ),
                              ),
                              SizedBox(height: 3),
                              SizedBox(
                                width: 450,
                                child: TextField(
                                  controller: _amountController,
                                  style: TextStyle(
                                    color: Colors.blueGrey.shade100,
                                  ),
                                  cursorColor: Colors.blueGrey.shade200,
                                  decoration: InputDecoration(
                                    enabledBorder: InputBorder.none,
                                    focusedBorder: InputBorder.none,
                                    hintText: '0.00',
                                    hintStyle: TextStyle(
                                      color: Colors.blueGrey.shade400,
                                      fontSize: 17,
                                    ),
                                    filled: true,
                                    fillColor: Colors.blueGrey.shade700,
                                    focusColor: Colors.grey.shade500,
                                  ),
                                ),
                              ),
                              SizedBox(height: 25),
                              SizedBox(
                                width: 155,
                                height: 50,
                                child: ElevatedButton(
                                  style: ElevatedButton.styleFrom(),
                                  onPressed: () => _confirmLoan(context, 'Leave me a Loan'),
                                  child: Text(
                                    'Confirm',
                                    style: TextStyle(
                                      fontFamily: 'Montserrat',
                                      fontWeight: FontWeight.bold,
                                      fontSize: 20,
                                      color: Colors.blueGrey.shade800,
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                );
              },
              child: SizedBox(
                width: double.infinity,
                height: 100,
                child: Row(
                  children: [
                    Image.asset('images/sit.png', width: 75, height: 75),
                    SizedBox(width: 20),
                    Text(
                      'Leave me a Loan',
                      style: TextStyle(
                        fontFamily: 'DMSerifDisplay',
                        color: Colors.black,
                        fontSize: 50,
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
