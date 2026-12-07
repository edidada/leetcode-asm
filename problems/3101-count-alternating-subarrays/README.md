# 3101. Count Alternating Subarrays

[LeetCode](https://leetcode.com/problems/count-alternating-subarrays/)

## 思路

交替子数组要求相邻元素两两不同。维护当前连续交替段的长度 `len`，以当前位置结尾的合法子数组有 `len` 个，累加即可。

## 复杂度

- 时间：O(n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
