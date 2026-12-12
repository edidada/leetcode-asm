# 769. Max Chunks To Make Sorted

[LeetCode](https://leetcode.com/problems/max-chunks-to-make-sorted/)

## 思路

`arr` 是 `0..n-1` 的排列，所以只需要扫一遍维护前缀最大值：只要当前最大值等于下标 `i`，前 `i+1` 个元素就刚好是 `0..i` 的一个排列，可以切分，计数加一。

## 复杂度

- 时间：O(n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。