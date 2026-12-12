# 3732. Maximum Product of Three Elements After One Replacement（GAS 版）

[LeetCode](https://leetcode.com/problems/maximum-product-of-three-elements-after-one-replacement/)

## 思路

替换值可以取到 -1e5 或 1e5，所以要考虑三类情况：三个元素都不含被替换的那个（原数组里最大三数积）、被替换的是 1e5（配原数组里最大的两数积）、被替换的是 -1e5（配原数组里最小的两数积）。这三类只涉及排序后的最前面三个和最后面三个元素，枚举这最多 6 个下标的所有二元组与三元组即可。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n log n)
- 空间：O(n)

> LeetCode does not accept assembly submissions; verified by the C test driver locally and in CI.
