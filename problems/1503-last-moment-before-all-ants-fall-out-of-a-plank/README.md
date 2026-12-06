# 1503. Last Moment Before All Ants Fall Out of a Plank

[LeetCode](https://leetcode.com/problems/last-moment-before-all-ants-fall-out-of-a-plank/)

## 思路

两只蚂蚁相撞后回头，等价于它们互相穿过继续前进。因此只需考虑初始方向：
向左的蚂蚁落下的时间为它的位置，向右的蚂蚁为 `n - 位置`，取最大值。

## 复杂度

- 时间：O(leftSize + rightSize)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
