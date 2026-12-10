# 2197. Replace Non-Coprime Numbers in Array（GAS 版）

[LeetCode](https://leetcode.com/problems/replace-non-coprime-numbers-in-array/)

## 思路

用栈模拟替换过程。对每个新元素 `x`，只要栈非空且 `gcd(栈顶, x) > 1`，
就把两者合并成 `lcm(栈顶, x) = 栈顶 / gcd * x`，弹出栈顶并继续与新的栈顶
比较；直到互质（或栈空）再压入 `x`。最终栈里的内容就是答案。

`gcd` 用欧几里得算法，中间量用 64 位，避免乘法溢出。

## GAS 要点

- 辅助数据放在 .bss 静态缓冲里，避免大数组占栈。
- 64 位除法用 divq，被除数由 rdx:rax 给出。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n log V)，每个元素最多入栈出栈一次
- 空间：O(n)（栈的静态缓冲区）

