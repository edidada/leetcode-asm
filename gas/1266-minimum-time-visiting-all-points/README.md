# 1266. Minimum Time Visiting All Points（GAS 版）

[LeetCode](https://leetcode.com/problems/minimum-time-visiting-all-points/)

## 思路

两点之间的最短时间为 max(|dx|, |dy|)，累加相邻点即可。

## GAS 要点

- 取绝对值用 sar 取出符号掩码再做 xor/sub 的三指令技巧。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)
