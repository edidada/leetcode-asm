# 581. Shortest Unsorted Continuous Subarray

[LeetCode](https://leetcode.com/problems/shortest-unsorted-continuous-subarray/)

## 思路

需要排序的最短区间由“最右侧被更小值打破升序的位置”和“最左侧被更大值打破升序的位置”决定：正向扫描维护前缀最大值，遇到更小元素就更新右端点；反向扫描维护后缀最小值，遇到更大元素就更新左端点。两端都未触发说明数组已有序。

## 复杂度

- 时间：O(n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
