# 2443. Sum of Number and Its Reverse

[LeetCode](https://leetcode.com/problems/sum-of-number-and-its-reverse/)

## 思路

枚举 `x` 从 0 到 `num`，逐位计算 `x` 的十进制反转，判断 `x + reverse(x)` 是否等于 `num`。一旦相等立即返回真。

## 复杂度

- 时间：O(n log n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
