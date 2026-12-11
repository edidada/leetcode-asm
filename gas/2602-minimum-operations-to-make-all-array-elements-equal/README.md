# 2602. Minimum Operations to Make All Array Elements Equal（GAS 版）

[LeetCode](https://leetcode.com/problems/minimum-operations-to-make-all-array-elements-equal/)

## 思路

对数组排序并构造前缀和。对每个查询 `q`，二分出第一个 `>= q` 的下标 `idx`：

- 左侧 `idx` 个元素都小于 `q`，代价为 `q * idx - pre[idx]`；
- 右侧 `n - idx` 个元素都不小于 `q`，代价为 `(pre[n] - pre[idx]) - (n - idx) * q`。

两部分相加即为该查询答案。

## GAS 要点

- 辅助数据放在 .bss 静态缓冲里，避免大数组占栈。
- 公共逻辑抽成 .L 局部子程序，用 call 复用。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O((n + q) log n)
- 空间：O(n)

