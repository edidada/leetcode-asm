# 295. Find Median from Data Stream

对顶堆：`lo` 为最大堆（存较小一半），`hi` 为最小堆（存较大一半），结构体 `{ int *lo; int *hi; int nlo; int nhi; }`。

- `addNum`：先压入 `lo`，把 `lo` 堆顶弹出压入 `hi`，若 `nhi > nlo` 再把 `hi` 堆顶挪回 `lo`；
- 始终满足 `nlo == nhi` 或 `nlo == nhi + 1`；
- `findMedian`：`nlo > nhi` 取 `lo[0]`，否则取二者均值的 double（`0.5` 用位模式 `0x3FE0000000000000` 装入 xmm）。

复杂度：`addNum` O(log n)，`findMedian` O(1)。
