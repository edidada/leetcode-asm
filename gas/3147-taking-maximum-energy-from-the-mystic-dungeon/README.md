# 3147. Taking Maximum Energy From the Mystic Dungeon（GAS 版）

[LeetCode](https://leetcode.com/problems/taking-maximum-energy-from-the-mystic-dungeon/)

## 思路

从某个位置 i 出发，会依次经过 i, i+k, i+2k, ...。倒序扫描数组，
令 `energy[i] += energy[i+k]`，累加后 `energy[i]` 就是从 i 出发能获得的总能量，
所有位置中的最大值即为答案。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)（原地修改）

