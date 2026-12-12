# 3403. Find the Lexicographically Largest String From the Box I（GAS 版）

[LeetCode](https://leetcode.com/problems/find-the-lexicographically-largest-string-from-the-box-i/)

## 思路

把 `word` 切成 `numFriends` 个非空段。若某段从下标 `i` 开始，为了给其余
`numFriends - 1` 段各留至少 1 个字符，它能取的最大长度为

```
len = min(n - i, n - numFriends + 1)
```

更长的同前缀字符串字典序更大，所以每个起点取最大长度即可。枚举所有起点，
逐字符比较候选与当前最优（公共前缀相同时更长的更大），把最优结果写入静态
缓冲区返回；`numFriends == 1` 时直接返回原字符串。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n²)
- 空间：O(n)

## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
