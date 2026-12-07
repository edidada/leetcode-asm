# 2578. Split With Minimum Sum

[LeetCode](https://leetcode.com/problems/split-with-minimum-sum/)

## 思路

把 `num` 的各位数字取出并升序排序，然后交替分配给两个数（第 0、2、4… 位给第一个数，第 1、3、5… 位给第二个数），最后两者相加。

这样更小的数字会落在更高的位置上，两个数之和最小。

## 复杂度

- 时间：O(d²)，d 为数字位数（最多 10，可视为常数）
- 空间：O(d)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
