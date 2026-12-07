# 2807. Insert Greatest Common Divisors in Linked List

[LeetCode](https://leetcode.com/problems/insert-greatest-common-divisors-in-linked-list/)

## 思路

遍历链表，对每一对相邻节点 `a`、`b`，用辗转相除法求出 `gcd(a->val, b->val)`，在 `a` 与 `b` 之间插入一个值为该 gcd 的新节点。为了不调用 libc，新节点从静态节点池中分配。

## 复杂度

- 时间：O(n log V)
- 空间：O(n)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
