# 1608. Special Array With X Elements Greater Than or Equal X（GAS 版）

[LeetCode](https://leetcode.com/problems/special-array-with-x-elements-greater-than-or-equal-x/)

## 思路

枚举 x 从 0 到 n，统计大于等于 x 的元素个数，恰好等于 x 时返回。

## GAS 要点

- 内层计数与比较共用寄存器，未命中则 x 加一继续。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n^2)
- 空间：O(1)
