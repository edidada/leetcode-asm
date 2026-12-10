# 2208. Minimum Operations to Halve Array Sum（GAS 版）

[LeetCode](https://leetcode.com/problems/minimum-operations-to-halve-array-sum/)

## 思路

每次把当前最大的元素减半，直到总和不超过原始总和的一半。

为了完全不使用浮点，所有元素在内部放大 `2^32` 倍存成 64 位整数，总和用
两个 64 位寄存器表示的 128 位整数维护，目标值为 `S << 31`。这样减半操作
在 32 次以内都是精确的，判断 `total <= target` 也只用整数比较。
取最大值借助 64 位大顶堆完成。

## GAS 要点

- 辅助数据放在 .bss 静态缓冲里，避免大数组占栈。
- 公共逻辑抽成 .L 局部子程序，用 call 复用。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O((n + k) log n)，k 为操作次数
- 空间：O(n)（堆的静态缓冲区）

