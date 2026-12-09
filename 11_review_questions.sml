(* CS361 - Programming Languages *)
(* Jaydautt Shastri *)
(* SML Review Questions and Practice *)

(* Question 1: Find the maximum of three numbers *)

fun maxThree(x:int,y:int,z:int) =
    if x > y andalso x > z then x
    else if y > z then y
    else z;

maxThree(5,8,3);

(* Question 2: Check if a number is even *)

fun isEven(n) = n mod 2 = 0;

isEven(8);
isEven(7);

(* Question 3: Find the product of list elements *)

fun product([]) = 1
  | product(x::xs) = x * product(xs);

product([1,2,3,4]);

(* Question 4: Check if an element exists in a list *)

fun contains(x,[]) = false
  | contains(x,y::ys) =
      if x = y then true
      else contains(x,ys);

contains(3,[1,2,3,4]);
contains(7,[1,2,3,4]);

(* Question 5: Count occurrences of an element *)

fun count(x,[]) = 0
  | count(x,y::ys) =
      if x = y then 1 + count(x,ys)
      else count(x,ys);

count(2,[1,2,2,3,2]);

(* Question 6: Find the last element of a list *)

fun last([]) = raise Empty
  | last([x]) = x
  | last(x::xs) = last(xs);

last([1,2,3,4,5]);

(* Question 7: Remove all occurrences of an element *)

fun remove(x,[]) = []
  | remove(x,y::ys) =
      if x = y then remove(x,ys)
      else y::remove(x,ys);

remove(2,[1,2,3,2,4]);

(* Question 8: Square all elements using map *)

fun squareAll(L) = map (fn x => x*x) L;

squareAll([1,2,3,4]);

(* Question 9: Find the sum of even numbers *)

fun sumEven([]) = 0
  | sumEven(x::xs) =
      if x mod 2 = 0 then x + sumEven(xs)
      else sumEven(xs);

sumEven([1,2,3,4,5,6]);

(* Question 10: Check if a list is a palindrome *)

fun isPalindrome(L) = L = List.rev(L);

isPalindrome([1,2,3,2,1]);
isPalindrome([1,2,3]);

(* Question 11: Curried multiplication function *)

fun multiply x y = x*y;

multiply 5 4;

val multiplyByThree = multiply 3;

multiplyByThree 5;

(* Question 12: Determine the types of expressions *)

val a = (5,3.5);
(* int * real *)

val b = [true,false,true];
(* bool list *)

val c = [[1,2],[3,4]];
(* int list list *)

fun example(x:int,y:real) = x;
(* int * real -> int *)

fun example2(x,y) = if x = 3 then 3.0 else y;
(* int * real -> real *)
