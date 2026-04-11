import 'book.dart';

class Customer {
  final int id;
  final String name;
  final List<Book> shoppingCart;
  // دالة البناء
  Customer({
    required this.id,
    required this.name,
  }) : shoppingCart = [];
  // اضافة كتاب الى السلة
  void addBookToCart(Book book, int quantity) {
    if (quantity <= 0){
      print("Try to enter a positive number");
    }
    else if (book.quantity <= 0){
      print("The quantity is out");
    }
    else if(book.quantity < quantity){
      print("There are only ${book.quantity}");
    }
    else{
    shoppingCart.add(book);
    book.displayBookInfo();
    print("Added $quantity books to your carts");}

  }
  // حساب الاجمالي
  double calculateTotal() {
    double total = 0;

    for (final book in shoppingCart) {
      total += book.price;
    }

    return total;
  }
}
