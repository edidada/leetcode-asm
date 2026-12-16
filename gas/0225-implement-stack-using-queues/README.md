# 225. Implement Stack using Queues

一个环形队列上做文章：

- `push(x)`：写到队尾 `(head + size) % cap`，`size++`；
- `top()`：直接读队尾（下标的环形取模），**不修改任何状态**，所以可以反复调用（这里踩过「旋转后再读」导致第二次 `top` 变化的坑）；
- `pop()`：把队首元素「出队再入队」重复 `size - 1` 次做旋转，原来最后入队的元素转到队首，再从队首出队；
- `empty()`：`size == 0`。

`push / top / empty` 为 `O(1)`，`pop` 为 `O(n)`。结构体字段：`q`（0）、`head`（8）、`size`（12）、`cap`（16）。旋转时 head 到达 `cap` 要回绕到 0，新队尾下标也要按 `cap` 取模。