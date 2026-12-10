# 520. Detect Capital（GAS 版）

[LeetCode](https://leetcode.com/problems/detect-capital/)

## 思路

合法情形只有全大写、全小写、或只有首字母大写。

## GAS 要点

- 统计大写个数后与长度、1 比较；字符判断用 ASCII 数值。
- 入口遵循 System V AMD64 ABI，.globl / .type / .size 导出符号，末尾用 .section .note.GNU-stack,"",@progbits 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)
