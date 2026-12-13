# 725. Split Linked List in Parts

[LeetCode](https://leetcode.com/problems/split-linked-list-in-parts/)

## 思路

先遍历求总长度 `len`，则每段基础长度是 `len / k`，前 `len % k` 段各多一个节点；再顺序走链表，逐段断开尾部指针填入结果数组，段数不足时补 `NULL`。

## 复杂度

- 时间 O(n + k)，空间 O(k)

## 文件

- `solution.asm` / `solution.s`：NASM / GAS 实现
- `test.c`：C 测试驱动（固定用例）

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
