# 147. Insertion Sort List

[LeetCode](https://leetcode.com/problems/insertion-sort-list/)

## 思路

哑结点 + 每个节点在已排序段里线性找插入位置。

## 复杂度

- 时间 O(n²)，空间 O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动（固定用例）

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
