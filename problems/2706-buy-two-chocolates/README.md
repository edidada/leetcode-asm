# 2706. Buy Two Chocolates

[LeetCode](https://leetcode.com/problems/buy-two-chocolates/)

## 思路

遍历价格数组，维护最小的两个价格。若二者之和不超过 `money`，返回 `money - sum`；否则一分钱都不花，返回 `money`。

## 复杂度

- 时间：O(n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
