(* CS361 - Programming Languages *)
(* Jaydautt Shastri *)
(* Recursive Functions *)

(* Maximum of two numbers *)

fun max(x,y) = if x > y then x else y;

max(5,8);
max(10,3);

(* Factorial of a number *)

fun fact(n) =
    if n = 0 then 1
    else n * fact(n-1);

fact(0);
fact(5);
fact(10);

(* Fibonacci sequence *)

fun fib(n) =
    if n = 0 orelse n = 1 then 1
    else fib(n-1) + fib(n-2);

fib(0);
fib(5);
fib(10);
fib(27);

(* Greatest Common Divisor *)

fun gcd(m,n) =
    if m = n then n
    else if m > n then gcd(m-n,n)
    else gcd(m,n-m);

gcd(12,30);
gcd(25,10);
gcd(125,56345);

(* Sum of natural numbers *)

fun sum(n) =
    if n = 0 then 0
    else n + sum(n-1);

sum(5);
sum(10);

(* Power of a number *)

fun power(x,n) =
    if n = 0 then 1
    else x * power(x,n-1);

power(2,3);
power(3,4);
