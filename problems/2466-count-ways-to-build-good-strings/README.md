# 2466. Count Ways To Build Good Strings

[LeetCode](https://leetcode.com/problems/count-ways-to-build-good-strings/)

## 思路

设 `dp[i]` 为得到长度 `i` 的字符串的方案数。每次可以追加 `zero` 个 `'0'`
或 `one` 个 `'1'`，于是

```
dp[i] = (i >= zero ? dp[i - zero] : 0) + (i >= one ? dp[i - one] : 0)
```

最终累加 `dp[low]` 到 `dp[high]`，全程对 `1e9+7` 取模。

## 复杂度

- 时间：O(high)
- 空间：O(high)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
