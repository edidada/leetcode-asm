# 1312. Minimum Insertion Steps to Make a String Palindrome（GAS 版）

[LeetCode](https://leetcode.com/problems/minimum-insertion-steps-to-make-a-string-palindrome/)

## 思路

在任意位置插入字符构造回文，最少插入次数等于 `n - LPS`，其中 LPS 是原串的最长回文子序列长度：保留的 LPS 字符不动，其余字符各配一个镜像插入即可。

LPS 用区间 DP：`dp[i][j]` 表示 `s[i..j]` 的 LPS 长度。

```
s[i] == s[j]: dp[i][j] = dp[i+1][j-1] + 2
s[i] != s[j]: dp[i][j] = max(dp[i+1][j], dp[i][j-1])
```

按区间长度从 2 到 n 递增填表。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n^2)
- 空间：O(n^2)
## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
