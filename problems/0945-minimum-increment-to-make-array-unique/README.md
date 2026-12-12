# 945. Minimum Increment to Make Array Unique

[LeetCode](https://leetcode.com/problems/minimum-increment-to-make-array-unique/)

## 思路

计数排序后从小到大贪心分配：每个数被抬到 `max(自身值, 上一个已占用值 + 1)`，累计差值即为最少增量。

## 复杂度

- 时间：O(n + V)
- 空间：O(V)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
