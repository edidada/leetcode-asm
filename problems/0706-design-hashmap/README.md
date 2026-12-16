# 706. Design HashMap

结构体 `{ int *vals; }`：值域 0..1000000，直接寻址表 1000001 个 int，初值用 `memset 0xFF` 置为 -1 表示不存在。

- `put` 直接写、`get` 直接读、`remove` 写回 -1。

复杂度：O(1)。
