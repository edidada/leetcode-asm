# 56. Merge Intervals（GAS 版）

[LeetCode](https://leetcode.com/problems/merge-intervals/)

## 思路

拷贝起点/终点到静态数组，插入排序后顺序合并为扁平结果。

## GAS 要点

- movl %eax, 4(%r13,%rdx,4) 完成向后移位，-4(%r8,%r11,4) 写入区间起点。
- 入口遵循 System V AMD64 ABI，.globl / .type / .size 导出符号，末尾用 .section .note.GNU-stack,"",@progbits 标记栈不可执行。

## 复杂度

- 时间：O(n^2)
- 空间：O(n)
