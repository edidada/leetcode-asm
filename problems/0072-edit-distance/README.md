# 72. Edit Distance

[LeetCode](https://leetcode.com/problems/edit-distance/)

## 思路

经典二维编辑距离 DP 压成一维滚动数组：插入、删除、替换三条转移取最小。

## 复杂度

- 时间：O(m*n)
- 空间：O(n)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
