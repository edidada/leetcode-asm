# 142. Linked List Cycle II

[LeetCode](https://leetcode.com/problems/linked-list-cycle-ii/)

## 思路

Floyd 判圈：相遇后一个指针回到 head，两指针同速前进即得入环点。

## 复杂度

- 时间 O(n)，空间 O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动（固定用例）

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
