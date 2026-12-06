# 1909. Remove One Element to Make the Array Strictly Increasing

[LeetCode](https://leetcode.com/problems/remove-one-element-to-make-the-array-strictly-increasing/)

## 思路

一次遍历，维护最后保留的两个值 `p1`、`p2`。当 `nums[i] <= p1` 时需要删除一个元素：

- 若 `nums[i] > p2`，删除 `p1`（让更小的 `nums[i]` 成为末尾，更有利于后续）。
- 否则只能删除 `nums[i]`。

删除次数超过 1 就返回 `false`。

## 复杂度

- 时间：O(n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
