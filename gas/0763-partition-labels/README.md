# 763. Partition Labels（GAS 版）

[LeetCode](https://leetcode.com/problems/partition-labels/)

## 思路

先遍历一遍记录每个字母最后出现的位置；再从前往后扫描，维护当前段的结束位置 end（遇到字母就把 end 更新为其最后位置与 end 的较大值）。当扫描下标走到 end 时，这一段的所有字母都不会出现在后面，于是切分并继续。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)

