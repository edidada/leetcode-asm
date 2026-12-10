# 1404. Number of Steps to Reduce a Number in Binary Representation to One（GAS 版）

[LeetCode](https://leetcode.com/problems/number-of-steps-to-reduce-a-number-in-binary-representation-to-one/)

## 思路

从最低位向最高位模拟，用进位表示低位结果：奇数需两步（加一、除二），偶数一步。

## GAS 要点

- 跳过最高位后若仍有进位，还需额外一步把它消掉。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)
