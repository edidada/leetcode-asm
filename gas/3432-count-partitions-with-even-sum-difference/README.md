# 3432. Count Partitions with Even Sum Difference（GAS 版）

[LeetCode](https://leetcode.com/problems/count-partitions-with-even-sum-difference/)

## 思路

任意切分的左右和之差等于 `total - 2 * 左半和`，其奇偶性与数组总和相同。
因此总和为偶数时有 `n - 1` 个合法切分，否则为 0。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)

## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
