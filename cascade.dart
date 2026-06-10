class Cascade {
  int? id;
  String? Name;

  void set(int id, String Name) {
    this.id = id;
    this.Name = Name;
  }

  void dispay() {
    print("ID: $id");
    print("Name: $Name");
  }
}

void main() {
  Cascade user1 = Cascade();
  Cascade user2 = Cascade();

  user1.set(1, "Mansur");
  user1.dispay();

  user2
  ..set(2, "Ernur")
  ..dispay();
}