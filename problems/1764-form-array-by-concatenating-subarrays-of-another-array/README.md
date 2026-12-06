# 1764. Form Array by Concatenating Subarrays of Another Array

[LeetCode](https://leetcode.com/problems/form-array-by-concatenating-subarrays-of-another-array/)

## 思路

按 `groups` 的顺序依次处理，每个 group 都必须在 `nums` 中从当前位置之后找到一段
完全相同的连续子数组，且各段不能重叠、必须按顺序出现。采用贪心：为每个 group
匹配最早出现的位置，给后面的 group 留下尽可能多的空间。

## 复杂度

- 时间：O(n * m)（n 为 `nums` 长度，m 为各 group 长度之和）
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
