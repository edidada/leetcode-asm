# 2894. Divisible and Non-divisible Sums Difference

[LeetCode](https://leetcode.com/problems/divisible-and-non-divisible-sums-difference/)

## 思路

按定义直接遍历 `1..n`：不能被 `m` 整除的数加入 `num1`，能被 `m` 整除的数加入 `num2`，最后返回 `num1 - num2`。实现时用一个累加器，遇到整除项就减，否则就加。

## 复杂度

- 时间：O(n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
