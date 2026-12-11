# 2540. Minimum Common Value（GAS 版）

[LeetCode](https://leetcode.com/problems/minimum-common-value/)

## 思路

两个数组都已升序排列，使用双指针：较小的一侧向前移动；相等时即得到最小公共值。任一指针越界说明没有公共元素，返回 `-1`。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n + m)
- 空间：O(1)

