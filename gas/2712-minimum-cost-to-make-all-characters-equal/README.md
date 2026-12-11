# 2712. Minimum Cost to Make All Characters Equal（GAS 版）

[LeetCode](https://leetcode.com/problems/minimum-cost-to-make-all-characters-equal/)

## 思路

相邻字符不同时，可以选择翻转左侧或右侧，代价取 `min(i, n-i)`。

## GAS 要点

- 比较结果用 cmov 做无分支选择。
- 字节读取统一用 movzbl，保证高 24 位清零。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)

