(* CS361 - Programming Languages *)
(* Jaydautt Shastri *)
(* Pattern Matching *)

(* Factorial using pattern matching *)

fun fact(0) = 1
  | fact(n) = n * fact(n-1);

fact(0);
fact(5);
fact(10);

(* Fibonacci using pattern matching *)

fun fib(0) = 1
  | fib(1) = 1
  | fib(n) = fib(n-1) + fib(n-2);

fib(5);
fib(10);
fib(15);

(* Length of a list *)

fun length([]) = 0
  | length(x::xs) = 1 + length(xs);

length([]);
length([1,7,5]);

(* Check if a list is empty *)

fun isEmpty([]) = true
  | isEmpty(x::xs) = false;

isEmpty([]);
isEmpty([1,2,3]);

(* Reverse a list *)

fun reverse([]) = []
  | reverse(x::xs) = reverse(xs) @ [x];

reverse([1,2,3]);
reverse([1.5,2.5,3.5]);

(* Concatenate two lists *)

fun concat([],y) = y
  | concat(x::xs,y) = x::concat(xs,y);

concat([1,2],[3,4]);

(* Sum of list elements *)

fun sumList([]) = 0
  | sumList(x::xs) = x + sumList(xs);

sumList([1,2,3,4,5]);
sumList([]);

(* Double all elements *)

fun doubleall([]) = []
  | doubleall(x::xs) = (2*x)::doubleall(xs);

doubleall([1,3,5,7]);

(* Add 5 to every element *)

fun addFive([]) = []
  | addFive(x::xs) = (x+5)::addFive(xs);

addFive([1,2,3]);

(* Filter even numbers *)

fun filterEven([]) = []
  | filterEven(x::xs) =
      if x mod 2 = 0 then x::filterEven(xs)
      else filterEven(xs);

filterEven([1,2,3,4,5,6]);
