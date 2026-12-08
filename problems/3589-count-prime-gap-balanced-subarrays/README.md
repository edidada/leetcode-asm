# 3589. Count Prime-Gap Balanced Subarrays

[LeetCode](https://leetcode.com/problems/count-prime-gap-balanced-subarrays/)

## 思路

滑动窗口，并用两个单调队列维护窗口内质数的最大值与最小值。当极差超过 `k` 时右移左边界 `L`。对每个右端点 `r`，记最近两个质数下标为 `prev1`、`prev2`；所有起点 `s ∈ [L, prev2]` 都保证窗口内至少有两个质数，贡献为 `prev2 - L + 1`。质数判定用筛法预处理。

## 复杂度

- 时间：O(n + V log log V)
- 空间：O(n + V)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
