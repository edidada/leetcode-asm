# 724. Find Pivot Index（GAS 版）

[LeetCode](https://leetcode.com/problems/find-pivot-index/)

## 思路

先求总和，再从左向右维护左侧和，判断左右是否相等。

## GAS 要点

- 右侧和 = total - left - nums[i]，用 subl 两步求出。
- 入口遵循 System V AMD64 ABI，.globl / .type / .size 导出符号，末尾用 .section .note.GNU-stack,"",@progbits 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)
