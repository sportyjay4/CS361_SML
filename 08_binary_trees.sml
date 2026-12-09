(* CS361 - Programming Languages *)
(* Jaydautt Shastri *)
(* Binary Trees *)

(* Define a binary tree datatype *)

datatype 'a BinaryTree = btempty
  | bt of 'a * 'a BinaryTree * 'a BinaryTree;

(* Create sample binary trees *)

val Tree1 = bt(3,btempty,btempty);

val Tree2 = bt(5,
    bt(1,btempty,btempty),
    btempty);

val Tree3 = bt(7,
    bt(4,btempty,btempty),
    bt(12,btempty,btempty));

(* Create a larger binary search tree *)

val Tree = bt(7,
    bt(4,
        bt(2,btempty,btempty),
        bt(6,btempty,btempty)),
    bt(12,
        bt(9,btempty,btempty),
        bt(15,btempty,btempty)));

(* Lookup function *)

fun lookup(btempty,_) = false
  | lookup(bt(root:int,left,right),x:int) =
      if x = root then true
      else if x < root then lookup(left,x)
      else lookup(right,x);

lookup(Tree,6);
lookup(Tree,1);
lookup(Tree,9);
lookup(Tree,15);
lookup(btempty,6);

(* Inorder traversal: Left, Root, Right *)

fun inorder(btempty) = []
  | inorder(bt(root,left,right)) =
      inorder(left) @ (root::inorder(right));

inorder(Tree);
inorder(Tree3);

(* Preorder traversal: Root, Left, Right *)

fun preorder(btempty) = []
  | preorder(bt(root,left,right)) =
      root::(preorder(left) @ preorder(right));

preorder(Tree);
preorder(Tree3);

(* Postorder traversal: Left, Right, Root *)

fun postorder(btempty) = []
  | postorder(bt(root,left,right)) =
      postorder(left) @ postorder(right) @ [root];

postorder(Tree);
postorder(Tree3);

(* Count the number of nodes *)

fun countNodes(btempty) = 0
  | countNodes(bt(root,left,right)) =
      1 + countNodes(left) + countNodes(right);

countNodes(Tree);
countNodes(Tree3);

(* Find the height of a tree *)

fun height(btempty) = 0
  | height(bt(root,left,right)) =
      1 + Int.max(height(left),height(right));

height(Tree);
height(Tree3);

(* Arithmetic expression tree *)

val Expression = bt("+",
    bt("*",
        bt("+",
            bt("2",btempty,btempty),
            bt("5",btempty,btempty)),
        bt("*",
            bt("3",btempty,btempty),
            bt("4",btempty,btempty))),
    bt("*",
        bt("1",btempty,btempty),
        bt("6",btempty,btempty)));

inorder(Expression);
preorder(Expression);
postorder(Expression);
