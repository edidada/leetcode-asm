# 382. Linked List Random Node

结构体 `{ int *vals; int n; unsigned state; }`。

- `solutionCreate`：两次遍历链表，先把值摊平到数组；
- `solutionGetRandom`：xorshift32 取 `rnd % n` 返回对应值。

复杂度：建表 O(n)，取随机 O(1)。
