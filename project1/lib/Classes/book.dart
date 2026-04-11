class Book {
  final int id;           // final لضمان عدم تغيير المعرف بعد الإنشاء
  final String title;     
  final double price;     
  int quantity;           // يمكن تغيير الكمية عند البيع أو الشراء

  // دالة البناء
  Book({
    required this.id,
    required this.title,
    required this.price,
    required this.quantity,
  });

  // عرض معلومات الكتاب
  void displayBookInfo() {
    print('Book ID: $id');
    print('Title: $title');
    print('Price: $price');
    print('Quantity: $quantity');
  }
}
