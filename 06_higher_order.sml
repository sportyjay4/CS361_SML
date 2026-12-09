(* CS361 - Programming Languages *)
(* Jaydautt Shastri *)
(* Higher-Order Functions *)

(* Apply a function to every element of a list *)

fun apply(f,L) =
    if L = [] then []
    else f(hd(L))::apply(f,tl(L));

(* Square function *)

fun square(x:int) = x*x;

apply(square,[2,3,4]);

(* Double function *)

fun double(x) = 2*x;

apply(double,[1,3,5,7]);

(* Built-in map function *)

map square [2,3,4];
map double [1,3,5,7];

(* Add 5 using map *)

fun addFive(L) = map (fn x => x+5) L;

addFive([1,2,3]);
addFive([5,10,15]);

(* Anonymous functions *)

map (fn x => x*x) [1,2,3,4];
map (fn x => x*3) [1,2,3];
map (fn x => x+10) [1,2,3];

(* Exponent function *)

fun exp(x,0) = 1
  | exp(x,y) = x * exp(x,y-1);

exp(2,3);
exp(3,4);

(* Curried exponent function *)

fun exp1 x 0 = 1
  | exp1 x y = x * exp1 x (y-1);

exp1 2 3;
exp1 3 4;

(* Partially instantiated functions *)

val powerThree = exp1 3;
val powerTen = exp1 10;

powerThree 2;
powerThree 3;
powerTen 2;
powerTen 3;

(* Curried addition *)

fun add x y = x+y;

add 5 3;

val addTen = add 10;

addTen 5;
addTen 20;
