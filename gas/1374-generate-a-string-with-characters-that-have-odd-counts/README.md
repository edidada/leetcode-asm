# 1374. Generate a String With Characters That Have Odd Counts（GAS 版）

[LeetCode](https://leetcode.com/problems/generate-a-string-with-characters-that-have-odd-counts/)

## 思路

先写入 n-1 个 a；n 为偶数时末位写 b，否则再写一个 a。

## GAS 要点

- 直接写 ASCII 常量 97/98，最后补终止符并返回缓冲区。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(n)
