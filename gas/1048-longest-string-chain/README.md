# 1048. Longest String Chain（GAS 版）

[LeetCode](https://leetcode.com/problems/longest-string-chain/)

## 思路

先按字符串长度升序排序，然后做 DP：`dp[i]` 表示以第 `i` 个单词结尾的最长链长。

对每个 `i` 枚举 `j < i`，若 `len[j] + 1 == len[i]` 且 `words[j]` 是 `words[i]` 的子序列（双指针判定），则 `dp[i] = max(dp[i], dp[j]+1)`。

> 注：这里允许 `words[j]` 删掉任意一个字符得到，与题目「加一个字符」等价。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n² · L)
- 空间：O(n)

## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。