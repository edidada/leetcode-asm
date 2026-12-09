# 3707. Equal Score Substrings

[LeetCode](https://leetcode.com/problems/equal-score-substrings/)

## 思路

先求整串分数 `total`，再从左往右累加前缀分数 `pre`，只要出现 `pre * 2 == total` 且右侧还有字符，就说明存在合法切分。

## 复杂度

- 时间：O(n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
