# 1092. Shortest Common Supersequence（GAS 版）

[LeetCode](https://leetcode.com/problems/shortest-common-supersequence/)

## 思路

最短公共超序列 = 把「最长公共子序列」嵌进两个串的合并结果里，长度是 `n + m - LCS`。

1. 先算后缀 DP：`dp[i][j]` 表示 `s1[i:]` 与 `s2[j:]` 的 LCS 长度，从后往前填表；
2. 再从头重建答案：字符相同就一起输出并同时前进；否则比较 `dp[i+1][j]` 与 `dp[i][j+1]`，走 LCS 更大的那边，把落单字符先输出；
3. 任一串走完后，把另一串剩余部分接上。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(nm)
- 空间：O(nm)

## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。