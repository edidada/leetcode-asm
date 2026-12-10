# 455. Assign Cookies（GAS 版）

[LeetCode](https://leetcode.com/problems/assign-cookies/)

## 思路

两个数组升序排序后双指针贪心匹配。

## GAS 要点

- 内部 .Lsort_int 为插入排序；5 次 push 保证调用前 16 字节对齐。
- 入口遵循 System V AMD64 ABI，.globl / .type / .size 导出符号，末尾用 .section .note.GNU-stack,"",@progbits 标记栈不可执行。

## 复杂度

- 时间：O(n^2 + m^2)
- 空间：O(1)
