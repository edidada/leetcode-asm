# 641. Design Circular Deque

环形数组：结构体 `{ int *a; int k; int head; int size; }`。

- `InsertFront`：满则 false，否则 `head = (head-1+k) % k` 再写入 `a[head]`；
- `InsertLast`：写 `a[(head+size) % k]`；
- `DeleteFront`：`head = (head+1) % k`；`DeleteLast` 仅 size--；
- `GetFront`/`GetRear` 空返回 -1。

复杂度：所有操作 O(1)。
