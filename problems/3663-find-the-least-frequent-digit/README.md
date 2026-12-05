# 3663. Find the Least Frequent Digit

[LeetCode](https://leetcode.com/problems/find-the-least-frequent-digit/)

## 思路

统计数字 `n` 中 0-9 各数字的出现次数。只在出现过的数字中比较频率，取频率最小者；若频率相同则取数值最小的数字。

## 复杂度

- 时间：O(log n + 10)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
