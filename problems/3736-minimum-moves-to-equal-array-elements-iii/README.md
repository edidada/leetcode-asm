# 3736. Minimum Moves to Equal Array Elements III

[LeetCode](https://leetcode.com/problems/minimum-moves-to-equal-array-elements-iii/)

## 思路

操作只能把元素加 1，所以目标值必须不小于最大值，取最大值时总步数最少：`sum(max - nums[i])`。

## 复杂度

- 时间：O(n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
