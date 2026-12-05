# 3456. Find Special Substring of Length K

[LeetCode](https://leetcode.com/problems/find-special-substring-of-length-k/)

## 思路

扫描字符串中的每个极大相同字符连续段，计算其长度。只要存在一个
长度恰好为 k 的连续段，就说明存在符合条件的特殊子串。

## 复杂度

- 时间：O(n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
