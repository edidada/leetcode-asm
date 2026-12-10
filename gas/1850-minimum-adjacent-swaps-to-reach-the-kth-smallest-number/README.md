# 1850. Minimum Adjacent Swaps to Reach the K-th Smallest Number（GAS 版）

[LeetCode](https://leetcode.com/problems/minimum-adjacent-swaps-to-reach-the-kth-smallest-number/)

## 思路

先连续求 k 次下一个排列得到目标串，再把原串逐位匹配到目标串并把目标字符冒泡左移，累计交换次数。

## GAS 要点

- 下一个排列用标准三步：找下降点、找右侧较大值、交换后翻转后缀。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(k*n + n^2)
- 空间：O(n)
