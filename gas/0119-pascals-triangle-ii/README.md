# 119. Pascal's Triangle II（GAS 版）

[LeetCode](https://leetcode.com/problems/pascals-triangle-ii/)

## 思路

同一块静态缓冲上逐行滚动：先补行尾 1，再从后往前累加左上角。

## GAS 要点

- incl (%rsi) 直接自增 returnSize；负位移 -4(%r8,%rdx,4) 读左上角。
- 入口遵循 System V AMD64 ABI，.globl / .type / .size 导出符号，末尾用 .section .note.GNU-stack,"",@progbits 标记栈不可执行。

## 复杂度

- 时间：O(k^2)
- 空间：O(k)
