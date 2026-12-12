# 3316. Find Maximum Removals From Source String（GAS 版）

[LeetCode](https://leetcode.com/problems/find-maximum-removals-from-source-string/)

## 思路

一维滚动 DP：`dp[j]` 表示处理完 source 的某个前缀、且已经匹配 pattern 前 `j`
个字符时，最多删除的字符数。

处理 source 的第 `i` 个字符时，从后往前更新：

- 不用它匹配：若该下标允许删除则 `dp[j] + 1`，否则保持 `dp[j]`；
- 若它与 `pattern[j-1]` 相同，也可以用它匹配：`dp[j-1]`。

从后往前更新保证 `dp[j-1]` 仍是上一行的值。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n · m)
- 空间：O(m)

## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
