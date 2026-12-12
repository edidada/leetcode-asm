# 3137. Minimum Number of Operations to Make Word K-Periodic（GAS 版）

[LeetCode](https://leetcode.com/problems/minimum-number-of-operations-to-make-word-k-periodic/)

## 思路

把单词按长度 `k` 切成若干块。一次操作可以替换任意一个块，因此最优策略是保留出现次数最多的那种块，把其余块都替换成它。答案为 `总块数 - 最大块频率`。

## GAS 要点

- 32 位除法用 divl，每次除法前把 edx 清零。
- 字节读取统一用 movzbl，保证高 24 位清零。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O((n/k)² × k)（暴力比较块）
- 空间：O(1)

