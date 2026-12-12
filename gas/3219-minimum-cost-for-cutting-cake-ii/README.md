# 3219. Minimum Cost for Cutting Cake II（GAS 版）

[LeetCode](https://leetcode.com/problems/minimum-cost-for-cutting-cake-ii/)

## 思路

与 3218 相同的降序贪心：横、纵切割代价从大到小处理，每次选择较大的代价，乘以另一方向当前的块数，再增加该方向块数。由于切割代价和块数都可能很大，总代价用 64 位整数累加。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O((m+n) log(m+n))
- 空间：O(m+n)

