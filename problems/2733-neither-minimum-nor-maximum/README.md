# 2733. Neither Minimum nor Maximum

[LeetCode](https://leetcode.com/problems/neither-minimum-nor-maximum/)

## 思路

若数组长度小于 3，不可能既不是最小值也不是最大值，返回 -1。否则任意三个数中一定存在一个中位数，它既不是这三个数的最小值也不是最大值，于是直接取前三个数的中位数。

## 复杂度

- 时间：O(1)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
