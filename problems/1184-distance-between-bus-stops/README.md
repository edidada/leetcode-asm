# 1184. Distance Between Bus Stops

[LeetCode](https://leetcode.com/problems/distance-between-bus-stops/)

## 思路

先规范化 start < destination，把区间内的边权之和作为顺时针距离，总和减去它就是另一方向的距离，两者取小。

## 复杂度

- 时间：O(n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
