# 19. Remove Nth Node From End of List（GAS 版）

[LeetCode](https://leetcode.com/problems/remove-nth-node-from-end-of-list/)

## 思路

哑结点 + 快慢指针，快指针先走 n 步再同步前进。

## GAS 要点

- 哑结点放在 .bss，用 movq %rdi, 8(%r8) 挂上原头结点。
- 入口遵循 System V AMD64 ABI，.globl / .type / .size 导出符号，末尾用 .section .note.GNU-stack,"",@progbits 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)
