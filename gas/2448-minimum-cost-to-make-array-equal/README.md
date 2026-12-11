# 2448. Minimum Cost to Make Array Equal（GAS 版）

[LeetCode](https://leetcode.com/problems/minimum-cost-to-make-array-equal/)

## 思路

总代价关于目标值是凸函数，最优目标为加权中位数。用二分查找定位中位数：比较 `f(mid)` 与 `f(mid+1)`，若前者不大于后者就向左收缩，否则向右收缩。最后用 64 位整数计算总代价。

## GAS 要点

- 公共逻辑抽成 .L 局部子程序，用 call 复用。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n log V)
- 空间：O(1)

