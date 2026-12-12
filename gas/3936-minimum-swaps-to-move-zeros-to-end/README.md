# 3936. Minimum Swaps to Move Zeros to End（GAS 版）

[LeetCode](https://leetcode.com/problems/minimum-swaps-to-move-zeros-to-end/)

## 思路

先统计 0 的个数 `z`，那么最后 `z` 个位置必须全是 0；这段区间里出现的非 0 元素个数就是最少交换次数。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)

## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
