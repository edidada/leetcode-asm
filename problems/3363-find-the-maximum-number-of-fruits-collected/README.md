# 3363. Find the Maximum Number of Fruits Collected

[LeetCode](https://leetcode.com/problems/find-the-maximum-number-of-fruits-collected/)

## 思路

三个孩子都必须恰好走 `n-1` 步到达右下角：

- 从 `(0,0)` 出发的孩子只能走主对角线；
- 从 `(0,n-1)` 出发的孩子只能在主对角线以上活动；
- 从 `(n-1,0)` 出发的孩子只能在主对角线以下活动。

三个区域除终点外互不重叠，可以分别计算。对两个三角形各做一次网格 DP，答案为：

`对角线元素和 + dp[n-2][n-1] + dp[n-1][n-2]`

## 复杂度

- 时间：O(n²)
- 空间：O(n²)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
