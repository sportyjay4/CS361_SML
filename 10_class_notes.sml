(* CS361 - Programming Languages *)
(* Jaydautt Shastri *)
(* SML In-Class Notes *)

(* Maximum of two numbers *)

fun max(x,y) = if x > y then x else y;

max(5,8);

(* Factorial of a number *)

fun fact(n) =
    if n = 0 then 1
    else n * fact(n-1);

fact(5);
fact(10);

(* Original class example: fact(13);
   May cause integer overflow. *)

(* Fibonacci sequence *)

fun fib(n) =
    if n = 0 orelse n = 1 then 1
    else fib(n-1) + fib(n-2);

fib(27);

(* Tuple example *)

val t = (1,true,(1,2));

#1(t);
#2(t);
#3(t);

(* Accessing nested tuple elements *)

#1(#3(t));
#2(#3(t));

(* Invalid tuple access from class *)
(* #5(t); *)

(* Empty list *)

[];

(* Length of a list *)

fun length(L) =
    if L = [] then 0
    else 1 + length(tl(L));

length([1,7,5]);

(* Class Exercise:
   Write a function that tests if a list is empty.
   Return true if empty, false otherwise. *)

fun isEmpty(L) =
    if L = [] then true
    else false;

isEmpty([]);
isEmpty([1,7,5]);

(* Alternative solution using pattern matching *)

fun isEmptyPattern([]) = true
  | isEmptyPattern(x::xs) = false;

isEmptyPattern([]);
isEmptyPattern([1,7,5]);
