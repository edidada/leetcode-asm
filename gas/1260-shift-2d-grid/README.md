# 1260. Shift 2D Grid（GAS 版）

[LeetCode](https://leetcode.com/problems/shift-2d-grid/)

## 思路

把二维网格按行优先拉平成一维，整体右移 `k` 位等价于

`out[idx] = in[(idx - k + P) % P]`，其中 `P = rows * cols`，`k` 先对 `P` 取模。

再按 `idx / cols`、`idx % cols` 写回二维数组。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(m·n)
- 空间：O(m·n)
## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
