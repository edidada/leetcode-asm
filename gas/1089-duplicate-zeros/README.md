# 1089. Duplicate Zeros（GAS 版）

[LeetCode](https://leetcode.com/problems/duplicate-zeros/)

## 思路

先统计零的个数得到虚拟写指针，再从后往前搬运并补零。

## GAS 要点

- 写指针越过数组末尾时跳过写入，天然处理原地扩容。
- 入口遵循 System V AMD64 ABI，.globl / .type / .size 导出符号，末尾用 .section .note.GNU-stack,"",@progbits 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)
