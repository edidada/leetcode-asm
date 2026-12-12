# 3818. Minimum Prefix Removal to Make Array Strictly Increasing

[LeetCode](https://leetcode.com/problems/minimum-prefix-removal-to-make-array-strictly-increasing/)

## 思路

删前缀后剩的是后缀，所以从右往左把满足 `nums[i-1] < nums[i]` 的位置不断左移，得到的起点即最小删除长度（用 64 位比较）。

## 复杂度

- 时间：O(n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
