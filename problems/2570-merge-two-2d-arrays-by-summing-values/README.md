# 2570. Merge Two 2D Arrays by Summing Values

[LeetCode](https://leetcode.com/problems/merge-two-2d-arrays-by-summing-values/)

## 思路

两个数组本身按 id 有序，双指针归并：id 较小的直接输出，id 相同则把两边的值相加，指针同步前进。

## 复杂度

- 时间：O(n + m)
- 空间：O(n + m)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
