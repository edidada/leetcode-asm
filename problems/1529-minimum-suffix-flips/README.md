# 1529. Minimum Suffix Flips

[LeetCode](https://leetcode.com/problems/minimum-suffix-flips/)

## 思路

初始字符串全为 `0`。从左往右扫描 target，当前位与期望不一致时必须翻转一次后缀
（之后的位都会跟着变），因此答案就是从 `0` 开始的状态变化次数。

## 复杂度

- 时间：O(n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
