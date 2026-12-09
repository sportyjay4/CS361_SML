(* CS361 - Programming Languages *)
(* Jaydautt Shastri *)
(* Tuples and Lists *)

(* Creating tuples *)

val t1 = (1,2,3);
val t2 = (4,(5.0,6));
val t3 = (7,8.0,"nine");
val t4 = (1,true,(1,2));

(* Accessing tuple elements *)

#1(t1);
#2(t1);
#3(t1);

#1(t2);
#2(t2);
#2(#2(t2));

#1(t4);
#2(t4);
#3(t4);

(* Creating lists *)

val numbers = [1,2,3,4,5];
val booleans = [true,false,true];
val names = ["Jay","John","Sam"];
val nested = [[1,2,3],[4,5],[6]];

(* Empty lists *)

[];
nil;

(* Head of a list *)

hd([1,2,3]);
hd([[1,2],[3]]);

(* Tail of a list *)

tl([1,2,3]);
tl([[1,2],[3]]);

(* Cons operator *)

5::[];
1::[2,3];
[1,2]::[[3],[4,5]];

(* List concatenation *)

[1,2] @ [3,4];
[] @ [5,6];

(* List equality *)

[1,2,3] = [1,2,3];
[1,2] = [2,1];
[1,2] <> [1,2,3];
tl([1]) = [];

(* Tuple equality *)

(1,2) = (1,2);
(1,2) = (2,3);
