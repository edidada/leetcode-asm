# 3137. Minimum Number of Operations to Make Word K-Periodic

[LeetCode](https://leetcode.com/problems/minimum-number-of-operations-to-make-word-k-periodic/)

## 思路

把单词按长度 `k` 切成若干块。一次操作可以替换任意一个块，因此最优策略是保留出现次数最多的那种块，把其余块都替换成它。答案为 `总块数 - 最大块频率`。

## 复杂度

- 时间：O((n/k)² × k)（暴力比较块）
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
