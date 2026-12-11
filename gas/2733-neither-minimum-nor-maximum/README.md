# 2733. Neither Minimum nor Maximum（GAS 版）

[LeetCode](https://leetcode.com/problems/neither-minimum-nor-maximum/)

## 思路

若数组长度小于 3，不可能既不是最小值也不是最大值，返回 -1。否则任意三个数中一定存在一个中位数，它既不是这三个数的最小值也不是最大值，于是直接取前三个数的中位数。

## GAS 要点

- 比较结果用 cmov 做无分支选择。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(1)
- 空间：O(1)

