# 86. Partition List（GAS 版）

[LeetCode](https://leetcode.com/problems/partition-list/)

## 思路

分别用两条哑结点链收集小于 x 与不小于 x 的结点，最后拼接。

## GAS 要点

- movq $0, 8(%r8) 初始化哑结点 next；不足 x 链为空时回退到另一条链头。
- 入口遵循 System V AMD64 ABI，.globl / .type / .size 导出符号，末尾用 .section .note.GNU-stack,"",@progbits 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)
