# 1290. Convert Binary Number in a Linked List to Integer（GAS 版）

[LeetCode](https://leetcode.com/problems/convert-binary-number-in-a-linked-list-to-integer/)

## 思路

从头到尾遍历链表，每读一位执行 result = result*2 + val。

## GAS 要点

- 结点 val 在偏移 0、next 在偏移 8，直接 orl 累加当前位。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)
