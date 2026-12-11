# 2894. Divisible and Non-divisible Sums Difference（GAS 版）

[LeetCode](https://leetcode.com/problems/divisible-and-non-divisible-sums-difference/)

## 思路

按定义直接遍历 `1..n`：不能被 `m` 整除的数加入 `num1`，能被 `m` 整除的数加入 `num2`，最后返回 `num1 - num2`。实现时用一个累加器，遇到整除项就减，否则就加。

## GAS 要点

- 32 位除法用 divl，每次除法前把 edx 清零。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)

