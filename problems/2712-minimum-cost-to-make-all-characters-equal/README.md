# 2712. Minimum Cost to Make All Characters Equal

[LeetCode](https://leetcode.com/problems/minimum-cost-to-make-all-characters-equal/)

## 思路

相邻字符不同时，可以选择翻转左侧或右侧，代价取 `min(i, n-i)`。

## 复杂度

- 时间：O(n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动
