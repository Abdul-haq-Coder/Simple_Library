import 'package:project1/Classes/book.dart';
import 'package:project1/Classes/store.dart';
import 'Classes/customer.dart';

void main(){
  var book1 = Book(id: 1, title: "The atomic hapits", price: 30.4, quantity: 16);
  var book2 = Book(id: 2, title: "The road to master fastAPI", price: 23.8, quantity: 13);
  var book3 = Book(id: 3, title: "How to study", price: 14.1, quantity: 12);
  var book4 = Book(id: 4, title: "The power of dominant culture", price: 35.4, quantity: 16);
  var book5 = Book(id: 1, title: "The art of war", price: 20.4, quantity: 10);
  var store = Store(inventory: [book1, book2, book3]);
  store.addBook(book4);
  store.addBook(book5);
  var cus1 = Customer(id: 1, name: "Abdulhaq");
  var cus2 = Customer(id: 2, name: "Malek");
  print(store.searchBook("surrounded by idiots"));
  print(store.searchBook("The atomic habits"));

  cus1.addBookToCart(book1, -10);
  cus1.addBookToCart(book1, 4);
  store.displayBooks();
  // cus2.addBookToCart(book2);
  // cus1.addBookToCart(book4);
  // cus2.addBookToCart(book5);
  // cus1.calculateTotal();
  // store.processPurchase(cus1);
  // cus2.addBookToCart(book3);
  cus2.addBookToCart(book1, 10);
  // cus2.calculateTotal();
  // store.processPurchase(cus2);


  
}