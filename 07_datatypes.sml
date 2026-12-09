(* CS361 - Programming Languages *)
(* Jaydautt Shastri *)
(* Datatypes *)

(* Define a natural number datatype *)

datatype Nat = Zero | Suc of Nat;

(* Examples of natural numbers *)

val zero = Zero;
val one = Suc(Zero);
val two = Suc(Suc(Zero));
val three = Suc(Suc(Suc(Zero)));

(* Addition of two natural numbers *)

fun plus n Zero = n
  | plus n (Suc(p)) = Suc(plus n p);

plus one one;
plus two three;
plus three zero;

(* Multiplication of two natural numbers *)

fun times n Zero = Zero
  | times n (Suc(p)) = plus (times n p) n;

times one one;
times two three;
times three zero;

(* Convert a natural number to an integer *)

fun natint Zero = 0
  | natint (Suc(n)) = natint(n) + 1;

natint(zero);
natint(one);
natint(three);

(* Convert an integer to a natural number *)

fun intnat 0 = Zero
  | intnat n = Suc(intnat(n-1));

intnat(0);
intnat(3);
intnat(5);

(* Testing addition and multiplication *)

natint(plus (intnat 3) (intnat 4));
natint(times (intnat 2) (intnat 5));

(* Additional datatype example *)

datatype Color = Red | Green | Blue;

fun colorName Red = "Red"
  | colorName Green = "Green"
  | colorName Blue = "Blue";

colorName Red;
colorName Green;
colorName Blue;
