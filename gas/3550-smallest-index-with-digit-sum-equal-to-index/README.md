# 3550. Smallest Index With Digit Sum Equal to Index（GAS 版）

[LeetCode](https://leetcode.com/problems/smallest-index-with-digit-sum-equal-to-index/)

## 思路

按顺序遍历数组，对每个 `nums[i]` 求各位数字之和，若等于下标 `i` 则立即返回；遍历结束仍未找到则返回 `-1`。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n log M)，M 为元素最大值
- 空间：O(1)

## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
