# 4065. Rearrange Array by Removing Distinct Values

[LeetCode](https://leetcode.com/problems/rearrange-array-by-removing-distinct-values/)

## 思路

第 r 轮取出的正是"出现次数 ≥ r"的所有不同值（升序），因此排序计数后按 `r = 1..maxCount` 依次输出即可。

## 复杂度

- 时间：O(n^2)
- 空间：O(n)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
