# 3459. Length of Longest V-Shaped Diagonal Segment

[LeetCode](https://leetcode.com/problems/length-of-longest-v-shaped-diagonal-segment/)

## 思路

合法路径从 `1` 开始，之后按 `2, 0, 2, 0, ...` 交替，并且只能沿对角线移动，最多顺时针转弯一次。

先对每个格子和四个对角线方向计算「一直走能走多长」的 `straight` 值。再计算 `turn` 值：在某个格子处顺时针转弯后能继续走的最长长度。两者的最大值就是答案。

## 复杂度

- 时间：O(rows * cols)
- 空间：O(rows * cols)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
