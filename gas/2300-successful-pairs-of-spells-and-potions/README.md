# 2300. Successful Pairs of Spells and Potions（GAS 版）

[LeetCode](https://leetcode.com/problems/successful-pairs-of-spells-and-potions/)

## 思路

先把药水升序排序。

对于每个咒语 `spell`，二分查找第一个满足 `spell * potion >= success` 的药水下标 `pos`。由于排序后乘积单调递增，所有从 `pos` 开始的药水都成功，因此成功配对数等于 `potionsSize - pos`。

乘积使用 64 位整数计算，避免 `int` 溢出。

## GAS 要点

- 辅助数据放在 .bss 静态缓冲里，避免大数组占栈。
- 公共逻辑抽成 .L 局部子程序，用 call 复用。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O((n + m) log m)
- 空间：O(n + m)

