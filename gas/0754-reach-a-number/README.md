# 754. Reach a Number（GAS 版）

[LeetCode](https://leetcode.com/problems/reach-a-number/)

## 思路

第 k 步走完后累计位移为 1+2+...+k；只要这个和 >= |target| 且与 |target| 同奇偶，就能通过把某一步反向把多出来的距离消成 0，于是递增 k 直到满足条件即可。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(sqrt(target))
- 空间：O(1)

