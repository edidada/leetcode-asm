# 2. Add Two Numbers（GAS 版）

[LeetCode](https://leetcode.com/problems/add-two-numbers/)

## 思路

逐位相加并传递进位，用哑结点串起静态结点池里新建的结果链。

## GAS 要点

- 结点布局为 val 偏移 0、next 偏移 8；leaq at_dummy(%rip), %r8 取静态缓冲区地址。
- 入口遵循 System V AMD64 ABI，.globl / .type / .size 导出符号，末尾用 .section .note.GNU-stack,"",@progbits 标记栈不可执行。

## 复杂度

- 时间：O(max(m,n))
- 空间：O(1)（静态结点池）
