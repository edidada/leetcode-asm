# 2483. Minimum Penalty for a Shop（GAS 版）

[LeetCode](https://leetcode.com/problems/minimum-penalty-for-a-shop/)

## 思路

枚举关门时刻 `j`。惩罚为：

- 在 `j` 之前到店却没有顾客的时刻（`'N'`）数量；
- 在 `j` 及之后仍有顾客到店（`'Y'`）的数量。

预处理总 `'Y'` 数作为初始后缀，从左到右扫描，经过 `'Y'` 时后缀减一，
经过 `'N'` 时前缀加一。取惩罚最小的最早时刻。

## GAS 要点

- 字节读取统一用 movzbl，保证高 24 位清零。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)

