# 1014. Best Sightseeing Pair

[LeetCode](https://leetcode.com/problems/best-sightseeing-pair/)

## 思路

得分 `values[i] + values[j] + i - j` 可以拆成 `(values[i] + i) + (values[j] - j)`。从左往右扫，用变量维护左侧最大的 `values[i] + i`，对每个 j 计算一次并更新答案，再用 `values[j] + j` 更新这个最大值。

## 复杂度

- 时间：O(n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。