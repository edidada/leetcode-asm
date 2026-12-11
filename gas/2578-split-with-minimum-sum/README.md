# 2578. Split With Minimum Sum（GAS 版）

[LeetCode](https://leetcode.com/problems/split-with-minimum-sum/)

## 思路

把 `num` 的各位数字取出并升序排序，然后交替分配给两个数（第 0、2、4… 位给第一个数，第 1、3、5… 位给第二个数），最后两者相加。

这样更小的数字会落在更高的位置上，两个数之和最小。

## GAS 要点

- 32 位除法用 divl，每次除法前把 edx 清零。
- 字节读取统一用 movzbl，保证高 24 位清零。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(d²)，d 为数字位数（最多 10，可视为常数）
- 空间：O(d)

