# 845. Longest Mountain in Array

[LeetCode](https://leetcode.com/problems/longest-mountain-in-array/)

## 思路

遍历每个位置，若它严格大于左右邻居就是山顶；再向左右扩展严格递增/递减的坡，取最长山。

## 复杂度

- 时间：O(n²) 最坏
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
