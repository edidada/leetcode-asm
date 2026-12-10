# 202. Happy Number（GAS 版）

[LeetCode](https://leetcode.com/problems/happy-number/)

## 思路

把数位平方和序列当链表，快慢指针判环，环入口为 1 即快乐数。

## GAS 要点

- .Ldigit_sq_sum 辅助例程内部再调用一次实现两步前进。
- 入口遵循 System V AMD64 ABI，.globl / .type / .size 导出符号，末尾用 .section .note.GNU-stack,"",@progbits 标记栈不可执行。

## 复杂度

- 时间：O(log n)
- 空间：O(1)
