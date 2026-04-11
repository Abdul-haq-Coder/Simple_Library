import 'book.dart';
import 'customer.dart';

class Store {
  final List<Book> inventory;
  //دالة البناء
  Store({required this.inventory});
  // إضافة كتاب
  void addBook(Book book) {
    inventory.add(book);
    
  }
  // بحث عن كتاب
  Book? searchBook(String title) {
    for (final book in inventory) {
      if (book.title == title) {
        return book;
      }
    }
    return null;
  }
  // عرض الكتب
  void displayBooks() {
    int count = 1;
    for (final book in inventory) {
      print('Book $count:');
      book.displayBookInfo();
      count++;
    }
  }
  // معالجة عملية الشراء
  void processPurchase(Customer customer) {
    final List<Book> purchasedBooks = [];
    // التحقق مما اذا كانت الكتب متوفرة
    for (final cartBook in customer.shoppingCart) {
      final storeBook = searchBook(cartBook.title);

      if (storeBook == null) {
        print('${cartBook.title} is not available in store');
        continue;
      }

      if (storeBook.quantity <= 0) {
        print('${storeBook.title} is out of stock');
        continue;
      }

      storeBook.quantity--;
      purchasedBooks.add(cartBook);
    }
    // دالة خاصة لكي لا تقوم دالة واحدة بأكثر من وظيفة
    _printReceipt(purchasedBooks, customer);
  }
  // طباعة الفاتورة
  void _printReceipt(List<Book> books, Customer customer) {
    print('========== Receipt ==========');

    for (final book in books) {
      book.displayBookInfo();
      print('-----------------------------');
    }

    print('Total: ${customer.calculateTotal()}');
  }
}
