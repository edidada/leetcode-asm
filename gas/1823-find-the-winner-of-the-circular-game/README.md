# 1823. Find the Winner of the Circular Game（GAS 版）

[LeetCode](https://leetcode.com/problems/find-the-winner-of-the-circular-game/)

## 思路

约瑟夫环递推：f(1)=0，f(i)=(f(i-1)+k) mod i，最后加一。

## GAS 要点

- 每步用 divl 同时得到商与余数，只保留余数。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)
