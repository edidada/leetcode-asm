# 1446. Consecutive Characters（GAS 版）

[LeetCode](https://leetcode.com/problems/consecutive-characters/)

## 思路

顺序扫描字符串，维护当前连续相同字符的长度和最大值。

## GAS 要点

- 用上一个字符的数值比较；字符串结束的 0 字节作为终止条件。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)
