# 2161. Partition Array According to Given Pivot

[LeetCode](https://leetcode.com/problems/partition-array-according-to-given-pivot/)

## 思路

先统计小于 `pivot` 和等于 `pivot` 的元素个数，从而确定三段在结果数组中的起始位置。再遍历原数组，把每个元素依次写入对应段，保证各段内部保持原来的相对顺序。

## 复杂度

- 时间：O(n)
- 空间：O(n)（结果数组）

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
