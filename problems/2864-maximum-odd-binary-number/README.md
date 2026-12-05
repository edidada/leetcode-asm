# 2864. Maximum Odd Binary Number

[LeetCode](https://leetcode.com/problems/maximum-odd-binary-number/)

## 思路

二进制数要为奇数，最后一位必须是 `1`。为了让数值最大，应把高位尽量填 `1`：先放 `ones - 1` 个 `1`，再放全部 `0`，最后放一个 `1`。结果写入静态缓冲区。

## 复杂度

- 时间：O(n)
- 空间：O(n)（输出缓冲区）

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
