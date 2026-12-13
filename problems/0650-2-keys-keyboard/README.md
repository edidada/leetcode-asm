# 650. 2 Keys Keyboard

[LeetCode](https://leetcode.com/problems/2-keys-keyboard/)

## 思路

设 `dp[i]` 为得到 i 个 `A` 的最少操作数。若 i 能被 j 整除（j < i），可以先做出 `i/j` 个字符再复制一次并粘贴 `j-1` 次，代价 `dp[i/j] + j`。对所有真因数取最小值即可，`dp[1] = 0`。结果等价于 i 的所有质因数之和。

## 复杂度

- 时间：O(n^2)
- 空间：O(n)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。