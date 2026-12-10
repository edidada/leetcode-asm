# 223. Rectangle Area（GAS 版）

[LeetCode](https://leetcode.com/problems/rectangle-area/)

## 思路

两矩形面积和减去交叠部分。

## GAS 要点

- 第 7、8 个参数在栈上：pushq %rbx 后位于 16(%rsp)、24(%rsp)。
- 入口遵循 System V AMD64 ABI，.globl / .type / .size 导出符号，末尾用 .section .note.GNU-stack,"",@progbits 标记栈不可执行。

## 复杂度

- 时间：O(1)
- 空间：O(1)
