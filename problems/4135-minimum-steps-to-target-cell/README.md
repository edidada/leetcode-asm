# 4135. Minimum Steps to Target Cell

[LeetCode](https://leetcode.com/problems/minimum-steps-to-target-cell/)

## 思路

格子用 4 位掩码表示开放方向（1 上、2 右、4 下、8 左），相邻格子的公共边状态一致。边界格子上朝外的开放方向就是入口，进入算 1 步；把所有入口当作距离 1 的多源起点，沿开放方向做 BFS，最后读目标格的距离（不可达为 -1）。

## 复杂度

- 时间：O(m * n)
- 空间：O(m * n)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
