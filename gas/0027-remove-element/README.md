# 27. Remove Element（GAS 版）

[LeetCode](https://leetcode.com/problems/remove-element/)

## 思路

快慢指针保留所有不等于 val 的元素。

## GAS 要点

- 三个参数分别在 rdi/esi/edx，新长度通过 eax 返回。
- 入口遵循 System V AMD64 ABI，.globl / .type / .size 导出符号，末尾用 .section .note.GNU-stack,"",@progbits 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)
