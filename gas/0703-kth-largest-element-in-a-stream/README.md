# 703. Kth Largest Element in a Stream

结构体 `{ int *heap; int size; int k; }`，维护大小为 k 的小根堆：

- 建堆：对每个初始元素调用 `kthLargestAdd`；
- `kthLargestAdd`：堆未满时追加并上浮；已满时若 `val <= heap[0]` 直接返回堆顶，否则替换堆顶后下沉；
- 返回值恒为 `heap[0]`（第 k 大）。

复杂度：`O(log k)` / 次。
