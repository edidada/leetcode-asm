# 3588. Find Maximum Area of a Triangle

[LeetCode](https://leetcode.com/problems/find-maximum-area-of-a-triangle/)

## 思路

枚举所有三元组，用叉积计算三角形面积的两倍：

`2*area = |(xj-xi)*(yk-yi) - (xk-xi)*(yj-yi)|`

取最大值；若所有点共线或点数不足三个，则返回 -1。

## 复杂度

- 时间：O(n³)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
