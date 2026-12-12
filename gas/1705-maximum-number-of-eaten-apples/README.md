# 1705. Maximum Number of Eaten Apples（GAS 版）

[LeetCode](https://leetcode.com/problems/maximum-number-of-eaten-apples/)

## 思路

每天先收下当天长出的苹果（记录到"过期日"桶里），然后吃掉"最早过期"的那一个。用一个只向前移动的指针 `cur` 指向最早的非空过期日，过期日小于今天的桶直接清空，因此整体是线性时间。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n + maxDay)
- 空间：O(maxDay)

> LeetCode does not accept assembly submissions; verified by the C test driver locally and in CI.
