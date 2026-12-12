# 982. Triples with Bitwise AND Equal To Zero（GAS 版）

[LeetCode](https://leetcode.com/problems/triples-with-bitwise-and-equal-to-zero/)

## 思路

枚举 O(n^2) 个有序点对，统计每个「按位与结果」出现次数（值域小于 2^16）。再对每个 k，把所有与 `nums[k]` 相与为 0 的点对计数累加，即得三元组数量。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n^2 + V·n)，V = 65536
- 空间：O(V)

## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。