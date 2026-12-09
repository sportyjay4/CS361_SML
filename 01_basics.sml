(* CS361 - Programming Languages *)
(* Jaydautt Shastri *)
(* SML Basics *)

(* Basic data types *)

10;
3.5;
true;
false;
"Hello World";

(* Arithmetic operations *)

3 + 2;
10 - 4;
5 * 3;
10 div 2;
10 mod 3;
10.0 / 2.0;

(* Boolean operations *)

not(true);
true andalso false;
true orelse false;

(* Binding names to values *)

val x = 10;
val y = 20;
val result = x + y;

result;

(* Function to double a number *)

fun double(x) = 2*x;

double(5);
double(10);

(* Function to square a number *)

fun square(x) = x*x;

square(4);

(* Maximum of two numbers *)

fun max(x,y) = if x > y then x else y;

max(5,8);

(* Maximum of three numbers *)

fun maxThree(x:int,y:int,z:int) =
    if x > y andalso x > z then x
    else if y > z then y
    else z;

maxThree(3,7,5);

(* Function using real numbers *)

fun f(x:real,y:real) = x*x+y+1.5;

f(2.0,3.0);
