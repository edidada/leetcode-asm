# 893. Groups of Special-Equivalent Strings

[LeetCode](https://leetcode.com/problems/groups-of-special-equivalent-strings/)

## 思路

特殊等价允许任意交换偶数位之间、奇数位之间的字符，因此两个串等价当且仅当“偶数位字符计数向量”与“奇数位字符计数向量”都相同。为每个单词算 52 字节的计数向量并去重即可。

## 复杂度

- 时间：O(n·L + n²·52)
- 空间：O(n)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
