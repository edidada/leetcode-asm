# 861. Score After Flipping Matrix（GAS 版）

[LeetCode](https://leetcode.com/problems/score-after-flipping-matrix/)

## 思路

高位权重最大，所以先用翻转行把所有行首变成 1；之后每一列独立选择“翻转该列”或“不翻转”，取 1 的个数较多的方案，按二进制权重累加。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(m·n)
- 空间：O(1)
