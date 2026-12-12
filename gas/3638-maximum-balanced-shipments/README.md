# 3638. Maximum Balanced Shipments（GAS 版）

[LeetCode](https://leetcode.com/problems/maximum-balanced-shipments/)

## 思路

顺序扫描并维护当前段的重量最大值：遇到比它小的包裹就把这一段收成一个平衡货运（末件严格小于段内最大值），段数加一并重置；否则更新最大值。这样每段都用尽量少的包裹，贪心最优。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)

> LeetCode does not accept assembly submissions; verified by the C test driver locally and in CI.
