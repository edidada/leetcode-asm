# 2180. Count Integers With Even Digit Sum（GAS 版）

[LeetCode](https://leetcode.com/problems/count-integers-with-even-digit-sum/)

## 思路

枚举 1 到 num 的每个整数，用除法和取余求出数位和，若为偶数则计数加一。

## GAS 要点

- 32 位除法用 divl，每次除法前把 edx 清零。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(num · log num)
- 空间：O(1)

