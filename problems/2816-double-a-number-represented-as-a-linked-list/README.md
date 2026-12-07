# 2816. Double a Number Represented as a Linked List

[LeetCode](https://leetcode.com/problems/double-a-number-represented-as-a-linked-list/)

## 思路

链表高位在前，不方便直接处理进位。先反转链表，从最低位开始逐位乘 2 并加上进位，写回当前位；若处理完后还有进位，就在尾部追加一个值为进位的新节点。最后再反转一次恢复高位在前。

## 复杂度

- 时间：O(n)
- 空间：O(1)（只额外使用一个进位节点）

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
