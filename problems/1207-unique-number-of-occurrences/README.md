# 1207. Unique Number of Occurrences

[LeetCode](https://leetcode.com/problems/unique-number-of-occurrences/)

## 思路

由于 `arr[i]` 在 `[-1000, 1000]` 范围内，用偏移 1000 的计数数组统计每个值的出现次数。再遍历计数数组，用另一个布尔数组检查每个出现次数是否第一次出现；若重复则返回 `false`。

## 复杂度

- 时间：O(n + V)，V = 2001
- 空间：O(V)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
