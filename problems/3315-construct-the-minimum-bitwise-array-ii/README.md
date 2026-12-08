# 3315. Construct the Minimum Bitwise Array II

[LeetCode](https://leetcode.com/problems/construct-the-minimum-bitwise-array-ii/)

## 思路

对奇数 `n`，设其末尾连续 1 的个数为 `t`，则最小解是 `n - 2^(t-1)`。
直观上，把最低的一段连续 1 的最高位清零，就能让 `x | (x + 1)` 恰好补回该位。
偶数没有解；题目中只有 `2` 属于这种情况，返回 -1。

## 复杂度

- 时间：O(n log V)
- 空间：O(n)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
