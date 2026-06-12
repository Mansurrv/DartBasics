class BankAccount {
  String _holderName;
  double _balance;
  static int totalAccounts = 0;

  BankAccount(this._holderName, [double initialBalance = 0])
      : _balance = initialBalance {
    totalAccounts++;
  }

  String get holderName => _holderName;

  set holderName(String value) {
    _holderName = value.trim().isEmpty ? 'Unknown' : value.trim();
  }

  double get balance => _balance;

  void deposit(double amount) {
    if (amount > 0) {
      _balance += amount;
    }
  }

  void withdraw(double amount) {
    if (amount > 0 && amount <= _balance) {
      _balance -= amount;
    }
  }

  static void showTotalAccounts() {
    print('Total bank accounts: $totalAccounts');
  }
}
