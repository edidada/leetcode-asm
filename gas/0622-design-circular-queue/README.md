# 622. Design Circular Queue

环形数组：结构体 `{ int *a; int k; int head; int size; }`。

- 入队：满则 false，否则写 `a[(head+size) % k]`，size++；
- 出队：空则 false，否则 `head = (head+1) % k`，size--；
- `Front` 取 `a[head]`，`Rear` 取 `a[(head+size-1) % k]`；
- 空/满判断比拼 size 与 0 / k。

复杂度：所有操作 O(1)。
