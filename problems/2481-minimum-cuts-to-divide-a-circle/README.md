# 2481. Minimum Cuts to Divide a Circle

[LeetCode](https://leetcode.com/problems/minimum-cuts-to-divide-a-circle/)

## 思路

当 `n == 1` 时不需要任何切割；当 `n >= 2` 时，从圆心向圆周的 `n` 个等分点各切一刀即可得到 `n` 块，因此答案为 `n`。

## 复杂度

- 时间：O(1)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
