# 3079. Find the Sum of Encrypted Integers（GAS 版）

[LeetCode](https://leetcode.com/problems/find-the-sum-of-encrypted-integers/)

## 思路

对每个整数逐位取出数字，记录最大数位和数字位数。加密值就是把最大数位重复相应位数，例如 `10 -> 11`、`21 -> 22`、`31 -> 33`。最后把所有加密值相加。

## GAS 要点

- 32 位除法用 divl，每次除法前把 edx 清零。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n × log V)
- 空间：O(1)

