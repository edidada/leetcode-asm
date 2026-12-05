# 2475. Number of Unequal Triplets in Array

[LeetCode](https://leetcode.com/problems/number-of-unequal-triplets-in-array/)

## 思路

直接三重循环枚举所有满足 `i < j < k` 的下标组合，检查三个元素是否两两不相等并计数。数组长度不超过 100，O(n³) 可以接受。

## 复杂度

- 时间：O(n³)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
