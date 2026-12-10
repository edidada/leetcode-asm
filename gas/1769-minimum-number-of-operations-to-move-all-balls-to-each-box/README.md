# 1769. Minimum Number of Operations to Move All Balls to Each Box（GAS 版）

[LeetCode](https://leetcode.com/problems/minimum-number-of-operations-to-move-all-balls-to-each-box/)

## 思路

两次扫描：从左到右累加左侧球数得到左侧贡献，再从右到左累加右侧贡献。

## GAS 要点

- 每次先累加球数再判定当前位，保证当前位的球不计入自身距离。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(n)
