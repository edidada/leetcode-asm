# 1218. Longest Arithmetic Subsequence of Given Difference（GAS 版）

[LeetCode](https://leetcode.com/problems/longest-arithmetic-subsequence-of-given-difference/)

## 思路

设 `dp[v]` 表示以数值 `v` 结尾、公差为 `difference` 的最长等差子序列长度。

顺序扫描数组，对每个 `v = arr[i]`：

```
dp[v] = dp[v - difference] + 1
```

因为差的绝对值固定，子序列的前一项唯一确定，所以按数组顺序更新天然保证下标递增。值域只有 `[-1e4, 1e4]`，用「值 + 20005」当下标直接查表即可。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(值域)

## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。