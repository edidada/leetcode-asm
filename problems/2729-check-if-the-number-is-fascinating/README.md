# 2729. Check if The Number is Fascinating

[LeetCode](https://leetcode.com/problems/check-if-the-number-is-fascinating/)

## 思路

分别取出 `n`、`2n`、`3n` 的每一位，用计数数组统计数字 1..9。若出现 0、某位重复，或最终有数字缺失，则不是 fascinating 数；否则所有条件满足。

## 复杂度

- 时间：O(log n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
