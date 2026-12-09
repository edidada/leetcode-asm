# 1481. Least Number of Unique Integers after K Removals

[LeetCode](https://leetcode.com/problems/least-number-of-unique-integers-after-k-removals/)

## 思路

排序后统计每个值的出现次数得到频率表，再对频率升序排序，贪心地整组删除频率最小的值，直到 k 用尽或不足再删一整组。

## 复杂度

- 时间：O(n log n)
- 空间：O(n)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
