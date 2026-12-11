# 2932. Maximum Strong Pair XOR I（GAS 版）

[LeetCode](https://leetcode.com/problems/maximum-strong-pair-xor-i/)

## 思路

强数对 `(x, y)` 需要满足 `|x - y| <= min(x, y)`。直接枚举所有下标对，对满足条件的数对计算异或并更新答案。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n²)
- 空间：O(1)

