# 496. Next Greater Element I

[LeetCode](https://leetcode.com/problems/next-greater-element-i/)

## 思路

暴力：对 nums1 的每个元素先在 nums2 里定位，再向右扫描第一个更大的数，找不到填 -1。

## 复杂度

- 时间 O(n*m)，空间 O(n) 输出

## 文件

- `solution.asm` / `solution.s`：NASM / GAS 实现
- `test.c`：C 测试驱动（固定用例）

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
