# 3770. Largest Prime from Consecutive Prime Sum

[LeetCode](https://leetcode.com/problems/largest-prime-from-consecutive-prime-sum/)

## 思路

先埃氏筛出 `[0, n]` 的素数，再从 2 起累加素数：每次检查「和 <= n 且和本身是素数」，满足就更新答案；一旦超过 `n` 即停止。

## 复杂度

- 时间：O(n log log n)
- 空间：O(n)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
