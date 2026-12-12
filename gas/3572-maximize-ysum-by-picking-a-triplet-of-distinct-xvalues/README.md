# 3572. Maximize Y-Sum by Picking a Triplet of Distinct X-Values（GAS 版）

[LeetCode](https://leetcode.com/problems/maximize-ysum-by-picking-a-triplet-of-distinct-xvalues/)

## 思路

只需要保留当前 `y` 最大的三个不同 `x`。遍历每个 `(x[i], y[i])`：若 `x[i]` 已在候选中，用更大的 `y` 更新；否则不足三个时直接加入，已满三个时替换掉 `y` 最小的候选。最后返回三个候选的 `y` 之和；不足三个不同 `x` 返回 -1。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)

## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
