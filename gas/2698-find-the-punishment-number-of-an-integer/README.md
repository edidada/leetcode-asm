# 2698. Find the Punishment Number of an Integer（GAS 版）

[LeetCode](https://leetcode.com/problems/find-the-punishment-number-of-an-integer/)

## 思路

对每个 `i`，把 `i * i` 的十进制数字串回溯切分成若干段，判断是否存在一种切分使得各段之和等于 `i`。由于每段都是非负整数，当前和超过 `i` 时可以提前剪枝。满足条件时把 `i * i` 累加到答案。

## GAS 要点

- 辅助数据放在 .bss 静态缓冲里，避免大数组占栈。
- 公共逻辑抽成 .L 局部子程序，用 call 复用。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n * 2^d)，`d` 为平方数的位数
- 空间：O(d)（递归栈）

