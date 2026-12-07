# 98. Validate Binary Search Tree

[LeetCode](https://leetcode.com/problems/validate-binary-search-tree/)

## 思路

递归携带开区间上下界，结点值必须严格落在区间内，下探时收紧边界。

## 复杂度

- 时间：O(n)
- 空间：O(h)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
