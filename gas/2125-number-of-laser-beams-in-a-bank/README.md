# 2125. Number of Laser Beams in a Bank（GAS 版）

[LeetCode](https://leetcode.com/problems/number-of-laser-beams-in-a-bank/)

## 思路

逐行统计 `'1'` 的数量。跳过全为 `'0'` 的行；对每个非空行，用它的数量乘以上一个非空行的数量并累加，然后更新“上一个非空行”。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(m * n)
- 空间：O(1)

