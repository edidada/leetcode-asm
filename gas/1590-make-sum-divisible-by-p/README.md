# 1590. Make Sum Divisible by P（GAS 版）

[LeetCode](https://leetcode.com/problems/make-sum-divisible-by-p/)

## 思路

记 total 模 p 为 rem，需要删除一个和模 p 等于 rem 的最短子数组；用前缀和模 p 加哈希表定位。

## GAS 要点

- 哈希表用 262144 槽开放寻址，key 存余数加一以区分空槽；前缀 0 预置在下标 -1。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(p)
