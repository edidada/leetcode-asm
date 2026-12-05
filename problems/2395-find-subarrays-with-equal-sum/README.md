# 2395. Find Subarrays With Equal Sum

[LeetCode](https://leetcode.com/problems/find-subarrays-with-equal-sum/)

## 思路

长度恰好为 2 的子数组由相邻两个元素组成。枚举所有相邻元素之和，用双重循环两两比较；若出现相等则返回 `true`。数组长度至多 1000，O(n²) 足够。

## 复杂度

- 时间：O(n²)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
