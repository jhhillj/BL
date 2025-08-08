import 'dart:math';

double calculateMonthlyPayment({
  required double principal,
  required double annualInterestRate,
  required int loanTermInYears,
}) {
  // Convert annual interest rate to monthly interest rate
  // and percentage to decimal
  double monthlyInterestRate = (annualInterestRate / 100) / 12;

  // Convert loan term in years to months
  int loanTermInMonths = loanTermInYears * 12;

  // If the monthly interest rate is 0, the payment is simply principal / loanTermInMonths
  if (monthlyInterestRate == 0) {
    return principal / loanTermInMonths;
  }

  // Calculate monthly payment using the PMT formula:
  // P = [ r * PV ] / [ 1 - ( 1 + r )^-n ]
  // Where:
  // P = Monthly Payment
  // r = Monthly Interest Rate
  // PV = Principal (Loan Amount)
  // n = Total Number of Payments (Loan Term in Months)
  double monthlyPayment = (monthlyInterestRate * principal) /
      (1 - pow(1 + monthlyInterestRate, -loanTermInMonths));

  return monthlyPayment;
}

// Example Usage (for testing purposes, can be removed in a Flutter app)
void main() {
  double loanAmount = 200000.0; // Example loan amount
  double annualRate = 4.5;      // Example annual interest rate (4.5%)
  int termYears = 30;           // Example loan term in years

  double monthlyPayment = calculateMonthlyPayment(
    principal: loanAmount,
    annualInterestRate: annualRate,
    loanTermInYears: termYears,
  );

  print('Loan Amount: $${loanAmount.toStringAsFixed(2)}');
  print('Annual Interest Rate: ${annualRate.toStringAsFixed(2)}%');
  print('Loan Term: ${termYears} years');
  print('Calculated Monthly Payment: $${monthlyPayment.toStringAsFixed(2)}');

  // Example with 0 interest rate
  double loanAmountNoInterest = 10000.0;
  double annualRateNoInterest = 0.0;
  int termYearsNoInterest = 5;
  double monthlyPaymentNoInterest = calculateMonthlyPayment(
    principal: loanAmountNoInterest,
    annualInterestRate: annualRateNoInterest,
    loanTermInYears: termYearsNoInterest,
  );
  print('\n--- Example with 0% Interest ---');
  print('Loan Amount: $${loanAmountNoInterest.toStringAsFixed(2)}');
  print('Annual Interest Rate: ${annualRateNoInterest.toStringAsFixed(2)}%');
  print('Loan Term: ${termYearsNoInterest} years');
  print('Calculated Monthly Payment: $${monthlyPaymentNoInterest.toStringAsFixed(2)}');
}
enum TransactionType {
  income,
  expense,
}

class Transaction {
  final String description;
  final double amount;
  final DateTime date;
  final TransactionType type;

  Transaction({
    required this.description,
    required this.amount,
    required this.date,
    required this.type,
  });

  @override
  String toString() {
    return "${type == TransactionType.income ? '+' : '-'}" +
           "${amount.toStringAsFixed(2)} " +
           "(${description}) on ${date.toLocal().toIso8601String().split('T')[0]}";
  }
}

class Ledger {
  final List<Transaction> _transactions = [];

  List<Transaction> get transactions => List.unmodifiable(_transactions);

  void addTransaction(Transaction transaction) {
    _transactions.add(transaction);
    // Sort transactions by date, newest first
    _transactions.sort((a, b) => b.date.compareTo(a.date));
  }

  double calculateBalance() {
    double balance = 0.0;
    for (var transaction in _transactions) {
      if (transaction.type == TransactionType.income) {
        balance += transaction.amount;
      } else {
        balance -= transaction.amount;
      }
    }
    return balance;
  }

  // Optional: Get total income
  double getTotalIncome() {
    return _transactions
        .where((t) => t.type == TransactionType.income)
        .fold(0.0, (sum, item) => sum + item.amount);
  }

  // Optional: Get total expenses
  double getTotalExpenses() {
    return _transactions
        .where((t) => t.type == TransactionType.expense)
        .fold(0.0, (sum, item) => sum + item.amount);
  }
}

// Example Usage (for testing purposes, can be removed in a Flutter app)
void main() {
  final ledger = Ledger();

  print("Initial Balance: $${ledger.calculateBalance().toStringAsFixed(2)}");

  ledger.addTransaction(Transaction(
    description: "Salary",
    amount: 3000.00,
    date: DateTime(2025, 7, 25),
    type: TransactionType.income,
  ));

  ledger.addTransaction(Transaction(
    description: "Groceries",
    amount: 150.50,
    date: DateTime(2025, 7, 26),
    type: TransactionType.expense,
  ));

  ledger.addTransaction(Transaction(
    description: "Rent",
    amount: 1200.00,
    date: DateTime(2025, 8, 1),
    type: TransactionType.expense,
  ));

  ledger.addTransaction(Transaction(
    description: "Freelance Work",
    amount: 500.00,
    date: DateTime(2025, 8, 5),
    type: TransactionType.income,
  ));

  print("\n--- Transactions ---");
  for (var t in ledger.transactions) {
    print(t);
  }

  print("\nTotal Income: $${ledger.getTotalIncome().toStringAsFixed(2)}");
  print("Total Expenses: $${ledger.getTotalExpenses().toStringAsFixed(2)}");
  print("Current Balance: $${ledger.calculateBalance().toStringAsFixed(2)}");
}






