# 2544. Alternating Digit Sum（GAS 版）

[LeetCode](https://leetcode.com/problems/alternating-digit-sum/)

## 思路

从最高位开始按 `+ - + -` 交替累加。由于除以 10 是从最低位开始取数，先统计总位数：位数为奇数时最低位取正号，否则取负号；随后每处理一位就翻转符号。

## GAS 要点

- 32 位除法用 divl，每次除法前把 edx 清零。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(log n)
- 空间：O(1)

