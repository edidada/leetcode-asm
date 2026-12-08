# 3223. Minimum Length of String After Operations

[LeetCode](https://leetcode.com/problems/minimum-length-of-string-after-operations/)

## 思路

分别统计每个字符的出现次数。对于出现次数 c > 0 的字符，操作最终能把数量压到：奇数时为 1，偶数时为 2。把所有字符的贡献相加即可。

## 复杂度

- 时间：O(n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
