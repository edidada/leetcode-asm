# 2262. Total Appeal of A String

[LeetCode](https://leetcode.com/problems/total-appeal-of-a-string/)

## 思路

字符串的 appeal 等于所有子串中不同字符个数之和。反过来统计每个位置 `i` 上的
字符对答案的贡献：它第一次出现在某个子串中时，左端点可以在 `last[c]+1..i`
之间选择，右端点可以在 `i..n-1` 之间选择，因此贡献为
`(i - last[c]) * (n - i)`。其中 `last[c]` 是字符 `c` 上一次出现的位置。

## 复杂度

- 时间：O(n)
- 空间：O(26)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
