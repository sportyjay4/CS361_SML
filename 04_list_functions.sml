(* CS361 - Programming Languages *)
(* Jaydautt Shastri *)
(* List Functions *)

(* Concatenation of two lists *)

fun concat(x,y) =
    if x = [] then y
    else hd(x)::concat(tl(x),y);

concat([1,2],[3,4,5]);
concat([],[1,2]);
concat([1,2],[]);

(* Length of a list *)

fun length(L) =
    if L = [] then 0
    else 1 + length(tl(L));

length([1,7,5]);
length([1,2,3,4,5]);
length([]);

(* Check if a list is empty *)

fun isEmpty(L) =
    if L = [] then true
    else false;

isEmpty([]);
isEmpty([1,7,5]);

(* Double all elements of a list *)

fun doubleall(L) =
    if L = [] then []
    else (2*hd(L))::doubleall(tl(L));

doubleall([1,3,5,7]);
doubleall([2,4,6]);

(* Reverse a list *)

fun reverse(L) =
    if L = [] then []
    else reverse(tl(L)) @ [hd(L)];

reverse([1,2,3]);
reverse([5,10,15,20]);

(* Sum of all elements in a list *)

fun sumList(L) =
    if L = [] then 0
    else hd(L) + sumList(tl(L));

sumList([1,2,3,4,5]);
sumList([]);

(* Add 5 to every element of a list *)

fun addFive(L) =
    if L = [] then []
    else (hd(L)+5)::addFive(tl(L));

addFive([1,2,3]);
addFive([5,10,15]);

(* Equality operations *)

(1,2) = (2,3);
[1,2] = [1,2,3];
[1,2] <> [1,2,3];
