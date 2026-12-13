# 456. 132 Pattern

[LeetCode](https://leetcode.com/problems/132-pattern/)

## 思路

从右向左扫描，维护一个单调递减栈（候选的 “3”），`third` 记录已经弹出元素中的最大值（候选的 “2”）。若当前元素小于 `third`，说明找到了 i<j<k 且 `nums[i] < nums[k] < nums[j]`。

## 复杂度

- 时间：O(n)
- 空间：O(n)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。