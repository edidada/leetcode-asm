# 3818. Minimum Prefix Removal to Make Array Strictly Increasing（GAS 版）

[LeetCode](https://leetcode.com/problems/minimum-prefix-removal-to-make-array-strictly-increasing/)

## 思路

删前缀后剩的是后缀，所以从右往左把满足 `nums[i-1] < nums[i]` 的位置不断左移，得到的起点即最小删除长度（用 64 位比较）。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)

## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
