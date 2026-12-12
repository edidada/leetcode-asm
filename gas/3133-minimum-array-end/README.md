# 3133. Minimum Array End（GAS 版）

[LeetCode](https://leetcode.com/problems/minimum-array-end/)

## 思路

数组严格递增，且所有元素的按位与等于 x，因此每个元素都必须包含 x 的全部 1 位。
把所有这样的数从小到大排列，第 n 个元素就是把 `n-1` 的二进制位从小到大
依次填入 x 的 0 位后得到的数，这也是最小的可能末项。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(log n + log x)
- 空间：O(1)

