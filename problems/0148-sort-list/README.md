# 148. Sort List

[LeetCode](https://leetcode.com/problems/sort-list/)

## 思路

链表节点值先收集到静态数组，用自底向上归并排序（宽度 1、2、4……逐层合并）排序，再按原链表顺序写回节点值。避免递归与额外堆分配，O(n log n) 且稳定。

## 复杂度

- 时间：O(n log n)
- 空间：O(n) 静态数组

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。