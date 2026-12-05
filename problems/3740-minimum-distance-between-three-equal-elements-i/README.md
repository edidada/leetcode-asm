# 3740. Minimum Distance Between Three Equal Elements I

[LeetCode](https://leetcode.com/problems/minimum-distance-between-three-equal-elements-i/)

## 思路

暴力枚举所有 `i < j < k`。当三个位置上的值相等时，距离为：

`(j - i) + (k - j) + (k - i) = 2 * (k - i)`

用这个值更新最小值。若没有任何有效三元组，返回 `-1`。

## 复杂度

- 时间：O(n^3)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
