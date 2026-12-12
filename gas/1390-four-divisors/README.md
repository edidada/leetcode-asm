# 1390. Four Divisors（GAS 版）

[LeetCode](https://leetcode.com/problems/four-divisors/)

## 思路

`nums[i] <= 1e5`，直接对每个数从 1 枚举到 `sqrt(v)`：

- 若 `i` 整除 `v`，则 `i` 与 `v/i` 都是因子（`i == v/i` 时只算一个）；
- 因子个数超过 4 立刻剪枝；
- 收尾时因子数正好是 4，就把因子和累加进答案。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n·sqrt(max))
- 空间：O(1)

## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
