# 1290. Convert Binary Number in a Linked List to Integer

[LeetCode](https://leetcode.com/problems/convert-binary-number-in-a-linked-list-to-integer/)

## 思路

链表中的二进制位按高位到低位排列。从头遍历，每读到一个结点就执行 `result = result * 2 + val`，遍历结束即得十进制值。

## 复杂度

- 时间：O(n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
