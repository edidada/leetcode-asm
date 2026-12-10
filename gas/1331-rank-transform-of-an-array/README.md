# 1331. Rank Transform of an Array（GAS 版）

[LeetCode](https://leetcode.com/problems/rank-transform-of-an-array/)

## 思路

复制数组排序去重得到唯一有序序列，再对每个原值二分查找其 1-based 名次。

## GAS 要点

- 去重用读写双指针原地压缩；二分用闭区间写法。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n^2)
- 空间：O(n)
