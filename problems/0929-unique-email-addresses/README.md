# 929. Unique Email Addresses

[LeetCode](https://leetcode.com/problems/unique-email-addresses/)

## 思路

先规范化：本地部分去掉 `.`、`+` 之后全部丢弃，域名原样保留；再把规范化字符串逐条与已保存的比较，不同的才计数。

## 复杂度

- 时间：O(n * L)
- 空间：O(n * L)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
