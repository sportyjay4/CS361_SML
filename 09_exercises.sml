(* CS361 - Programming Languages *)
(* Jaydautt Shastri *)
(* SML Exercises *)

(* Question 1: What are the types in SML? *)

(* Basic types: int, real, bool, string, char, unit *)
(* Other types: tuples, lists, functions, datatypes *)

val a = 10;
val b = 5.5;
val c = true;
val d = "Hello";
val e = #"A";
val u = ();

(* Question 2: Give expressions or functions
   of the following types *)

(* a. int * real *)

val t = (5,3.5);

(* b. (int * real) -> int *)

fun first(x:int,y:real) = x;

first(5,3.5);

(* c. bool list *)

val boolList = [true,false,true];

(* d. bool list list *)

val nestedBoolList = [[true,false],[false,true]];

(* Question 3: What is the type of this function? *)

fun f(x,y) = if x = 3 then 3.0 else y;

(* Answer: int * real -> real *)

(* x is an integer because it is compared with 3.
   y is a real because both branches must return
   the same type. *)

f(3,5.5);
f(4,5.5);

(* Question 4: Write the Fibonacci function
   using pattern matching *)

fun fib(0) = 1
  | fib(1) = 1
  | fib(n) = fib(n-1) + fib(n-2);

fib(0);
fib(1);
fib(5);
fib(10);
fib(27);

(* Question 5: Add 5 to all elements of a list
   without map and with map *)

(* Without map *)

fun addFive([]) = []
  | addFive(x::xs) = (x+5)::addFive(xs);

addFive([1,2,3]);
addFive([5,10,15]);
addFive([]);

(* With map *)

fun addFiveMap(L) = map (fn x => x+5) L;

addFiveMap([1,2,3]);
addFiveMap([5,10,15]);
addFiveMap([]);


