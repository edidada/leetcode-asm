# 2094. Finding 3-Digit Even Numbers（GAS 版）

[LeetCode](https://leetcode.com/problems/finding-3-digit-even-numbers/)

## 思路

统计每个数字出现次数，枚举 100..999 的偶数并逐位检查计数，检查时临时扣减、之后恢复。

## GAS 要点

- 百位、十位不足时提前返回并逐层恢复；只考虑偶数是关键剪枝。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(900 * 3)
- 空间：O(1)
