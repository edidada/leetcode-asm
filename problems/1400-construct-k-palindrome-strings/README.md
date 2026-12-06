# 1400. Construct K Palindrome Strings

[LeetCode](https://leetcode.com/problems/construct-k-palindrome-strings/)

## 思路

设字符串长度为 n，出现次数为奇数的字符个数为 odd。
要拆成 k 个非空回文串，必须同时满足：

- `n >= k`，否则字符数量不足；
- `odd <= k`，因为每个出现奇数次的字符都需要占据一个回文串的中心，
  而剩下的出现偶数次的字符可以成对放入任意回文串。

两个条件都满足时返回 `true`，否则返回 `false`。

## 复杂度

- 时间：O(n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
