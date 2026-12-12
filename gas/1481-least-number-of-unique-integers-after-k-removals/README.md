# 1481. Least Number of Unique Integers after K Removals（GAS 版）

[LeetCode](https://leetcode.com/problems/least-number-of-unique-integers-after-k-removals/)

## 思路

排序后统计每个值的出现次数得到频率表，再对频率升序排序，贪心地整组删除频率最小的值，直到 k 用尽或不足再删一整组。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n log n)
- 空间：O(n)

## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
