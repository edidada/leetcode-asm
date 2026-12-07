# 2717. Semi-Ordered Permutation

[LeetCode](https://leetcode.com/problems/semi-ordered-permutation/)

## 思路

找到 1 和 n 的位置。若 1 在 n 左侧，移动次数为 `pos1 + (n-1-posn)`；否则两者交换时少一次。

## 复杂度

- 时间：O(n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动
