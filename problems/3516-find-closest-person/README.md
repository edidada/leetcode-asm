# 3516. Find Closest Person

[LeetCode](https://leetcode.com/problems/find-closest-person/)

## 思路

分别计算 `|x - z|` 和 `|y - z|`，比较大小：第一个人更近返回 1，第二个人更近返回 2，距离相同返回 0。绝对值通过符号位技巧实现。

## 复杂度

- 时间：O(1)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
