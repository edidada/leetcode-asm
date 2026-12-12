# 4120. Count Dominant Elements（GAS 版）

[LeetCode](https://leetcode.com/problems/count-dominant-elements/)

## 思路

`nums[i] >= 邻居平均值` 等价于 `2 * nums[i] >= 邻居之和`，端点只有一个邻居时直接比较，单元素数组恒为 1。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)

## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
