# 1365. How Many Numbers Are Smaller Than the Current Number

[LeetCode](https://leetcode.com/problems/how-many-numbers-are-smaller-than-the-current-number/)

## 思路

对每个位置 `i`，再遍历一遍数组，统计满足 `nums[j] < nums[i]` 的元素个数，写入结果数组。

## 复杂度

- 时间：O(n^2)
- 空间：O(n)（返回结果）

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
