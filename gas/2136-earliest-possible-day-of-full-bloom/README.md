# 2136. Earliest Possible Day of Full Bloom（GAS 版）

[LeetCode](https://leetcode.com/problems/earliest-possible-day-of-full-bloom/)

## 思路

种植是串行的，生长可以并行，因此生长时间越长的种子越应该先种。按 `growTime` 降序排序后依次种植：累计种植天数 `acc`，该花的开花日就是 `acc + growTime[i]`，答案取最大值。

排序用 64 位键 `growTime<<20 | 下标` 的堆排序，避免多关键字比较。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n log n)
- 空间：O(n)

> LeetCode does not accept assembly submissions; verified by the C test driver locally and in CI.
