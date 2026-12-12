# 3099. Harshad Number（GAS 版）

[LeetCode](https://leetcode.com/problems/harshad-number/)

## 思路

先逐位取出 `x` 的十进制数字并求和。若 `x` 能被数字和整除（即 `x % sum == 0`），说明它是 Harshad 数，返回该数字和；否则返回 `-1`。

## GAS 要点

- 32 位除法用 divl，每次除法前把 edx 清零。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(log x)
- 空间：O(1)

