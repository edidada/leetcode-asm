# 1389. Create Target Array in the Given Order（GAS 版）

[LeetCode](https://leetcode.com/problems/create-target-array-in-the-given-order/)

## 思路

依次把 nums[i] 插入 index[i] 位置，先把该位置右侧元素整体后移一位再写入。

## GAS 要点

- 后移从当前长度开始倒序搬运，天然避免覆盖。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n^2)
- 空间：O(n)
