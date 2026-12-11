# 2598. Smallest Missing Non-negative Integer After Operations（GAS 版）

[LeetCode](https://leetcode.com/problems/smallest-missing-non-negative-integer-after-operations/)

## 思路

每个数字只能加上或减去 `value` 的整数倍，因此它最终能变成哪些数只取决于它对
`value` 的余数。统计每个余数有多少个数字，然后从 0 开始，每次消耗一个对应
余数，直到某个余数的计数为 0，当前值就是答案。

## GAS 要点

- 辅助数据放在 .bss 静态缓冲里，避免大数组占栈。
- 大块清零用 rep stos，前面先 cld 明确方向标志。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n + answer)
- 空间：O(value)

