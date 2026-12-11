# 2354. Number of Excellent Pairs（GAS 版）

[LeetCode](https://leetcode.com/problems/number-of-excellent-pairs/)

## 思路

利用恒等式：

```
popcount(a & b) + popcount(a | b) = popcount(a) + popcount(b)
```

于是“优质”只取决于两个数的置位数之和是否不小于 `k`。数对与顺序有关，且相同的值只算一次，因此先排序去重，再用 `freq[popcount]` 统计每种置位数的出现次数。

最后枚举置位数 `i`、`j`，若 `i + j >= k`，就把 `freq[i] * freq[j]` 累加到答案中（有序对，包含 `(v, v)`）。

## GAS 要点

- 辅助数据放在 .bss 静态缓冲里，避免大数组占栈。
- 公共逻辑抽成 .L 局部子程序，用 call 复用。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n log n)
- 空间：O(n)

