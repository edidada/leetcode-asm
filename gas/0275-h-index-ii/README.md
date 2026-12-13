# 275. H-Index II

有序引用数组上二分：`h` 指数满足 `citations[n-h] >= h`，等价于找第一个 `citations[mid] >= n - mid` 的位置，答案即 `n - lo`。

- 静态区：无，纯寄存器。
- 关键实现：`lo=0, hi=n` 的左闭右开二分；`mid` 用 `(lo+hi)/2`，比较 `citations[mid]` 与 `n-mid`；命中时收缩 `hi`，否则 `lo=mid+1`。
- 边界：空数组返回 0；全部为 0 返回 0；`n` 全满足返回 `n`。
- 复杂度：时间 `O(log n)`，空间 `O(1)`。