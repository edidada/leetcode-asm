# 2064. Minimized Maximum of Products Distributed to Any Store（GAS 版）

[LeetCode](https://leetcode.com/problems/minimized-maximum-of-products-distributed-to-any-store/)

## 思路

二分每家店的上限，每种商品需要 ceil(quantity/x) 家店，总数不超过 n 即可行。

## GAS 要点

- 上界取最大商品量；累加时超过 n 立即剪枝。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(m log V)
- 空间：O(1)
