# 166. Fraction to Recurring Decimal

[LeetCode](https://leetcode.com/problems/fraction-to-recurring-decimal/)

## 思路

64 位长除法 + 余数哈希检测循环节

## 复杂度

- 时间 O(len)，空间 O(len)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动（固定用例）

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
