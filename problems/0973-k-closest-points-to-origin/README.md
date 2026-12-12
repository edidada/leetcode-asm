# 973. K Closest Points to Origin

[LeetCode](https://leetcode.com/problems/k-closest-points-to-origin/)

## 思路

用平方距离避免开根：做 k 轮线性选择，每轮取未被选中的最近点（O(nk)），结果按 `[x, y]` 返回。

## 复杂度

- 时间：O(n * k)
- 空间：O(n)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
