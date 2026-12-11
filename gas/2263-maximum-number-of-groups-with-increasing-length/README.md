# 2263. Maximum Number of Groups With Increasing Length（GAS 版）

[LeetCode](https://leetcode.com/problems/maximum-number-of-groups-with-increasing-length/)

## 思路

将 `usageLimits` 升序排序，然后从左到右累加可用次数。如果要构造长度分别为
`1,2,...,g` 的 `g` 个组，至少需要 `g*(g+1)/2` 个元素。只要当前累计值达到
下一个组所需的元素数，就让组数加一。

## GAS 要点

- 公共逻辑抽成 .L 局部子程序，用 call 复用。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n log n)
- 空间：O(1)

