# 2269. Find the K-Beauty of a Number

[LeetCode](https://leetcode.com/problems/find-the-k-beauty-of-a-number/)

## 思路

先把 `num` 转成十进制字符串，然后枚举所有长度为 `k` 的连续子串。把子串按十进制解析成整数，若该整数不为 0 且 `num` 能被它整除，则 k-beauty 计数加一。

## 复杂度

- 时间：O(d × k)，d 为位数
- 空间：O(d)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
