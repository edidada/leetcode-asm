# 2466. Count Ways To Build Good Strings（GAS 版）

[LeetCode](https://leetcode.com/problems/count-ways-to-build-good-strings/)

## 思路

设 `dp[i]` 为得到长度 `i` 的字符串的方案数。每次可以追加 `zero` 个 `'0'`
或 `one` 个 `'1'`，于是

```
dp[i] = (i >= zero ? dp[i - zero] : 0) + (i >= one ? dp[i - one] : 0)
```

最终累加 `dp[low]` 到 `dp[high]`，全程对 `1e9+7` 取模。

## GAS 要点

- 辅助数据放在 .bss 静态缓冲里，避免大数组占栈。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(high)
- 空间：O(high)

