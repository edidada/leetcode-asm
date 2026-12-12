# 3229. Minimum Operations to Make Array Equal to Target（GAS 版）

[LeetCode](https://leetcode.com/problems/minimum-operations-to-make-array-equal-to-target/)

## 思路

记 `diff[i] = nums[i] - target[i]`。一次操作可以把任意连续区间同时加一或减一。
把 `diff` 看成高度剖面，最少操作数就是轮廓的所有“正上升”之和：

- 在最前面和最后面各补一个 0；
- 答案累加 `max(0, diff[i] - diff[i-1])`，包括最后回落到 0 的那一段。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)

## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
