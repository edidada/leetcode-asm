# 1573. Number of Ways to Split a String（GAS 版）

[LeetCode](https://leetcode.com/problems/number-of-ways-to-split-a-string/)

## 思路

三段中 1 的个数必须相等；没有 1 时答案为 C(n-1,2)，否则为两处可选切点数量的乘积。

## GAS 要点

- 切点数量等于对应 1 之后连续零的个数加一；乘积用 64 位并取模。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)
