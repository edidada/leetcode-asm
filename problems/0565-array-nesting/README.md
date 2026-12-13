# 565. Array Nesting

[LeetCode](https://leetcode.com/problems/array-nesting/)

## 思路

数组本身构成若干置换环，从每个未访问下标出发沿 `nums[j]` 走一圈，记录环长并标记访问，取最大值。

## 复杂度

- 时间：O(n)
- 空间：O(n)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。