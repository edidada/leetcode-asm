# 1155. Number of Dice Rolls With Target Sum（GAS 版）

[LeetCode](https://leetcode.com/problems/number-of-dice-rolls-with-target-sum/)

## 思路

按骰子个数做 DP：`dp[s]` 表示已经掷了若干骰子、总和为 `s` 的方案数。

再掷一个骰子（点数 1..k）后：

`next[s] = Σ dp[s-v]`，`v = 1..k`，`s-v >= 0`

掷完 n 个骰子后 `dp[target]` 就是答案，中途对 `10^9+7` 取模。两行滚动数组即可。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n · k · target)
- 空间：O(target)

## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。