# 507. Perfect Number

[LeetCode](https://leetcode.com/problems/perfect-number/)

## 思路

从 2 枚举到 sqrt(num)，成对累加真因子（避免重复加平方根），最后与 num 比较。

## 复杂度

- 时间 O(sqrt(n))，空间 O(1)

## 文件

- `solution.asm` / `solution.s`：NASM / GAS 实现
- `test.c`：C 测试驱动（固定用例）

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
