# 779. K-th Symbol in Grammar（GAS 版）

[LeetCode](https://leetcode.com/problems/k-th-symbol-in-grammar/)

## 思路

第 n 行第 k 个符号只取决于 k-1 的二进制中 1 的个数奇偶性：偶数个 1 为 0，奇数个 1 为 1。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(log k)
- 空间：O(1)

