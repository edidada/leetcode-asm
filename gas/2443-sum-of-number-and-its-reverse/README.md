# 2443. Sum of Number and Its Reverse（GAS 版）

[LeetCode](https://leetcode.com/problems/sum-of-number-and-its-reverse/)

## 思路

枚举 `x` 从 0 到 `num`，逐位计算 `x` 的十进制反转，判断 `x + reverse(x)` 是否等于 `num`。一旦相等立即返回真。

## GAS 要点

- 32 位除法用 divl，每次除法前把 edx 清零。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n log n)
- 空间：O(1)

