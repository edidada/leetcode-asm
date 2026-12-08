# 3218. Minimum Cost for Cutting Cake I

[LeetCode](https://leetcode.com/problems/minimum-cost-for-cutting-cake-i/)

## 思路

横向切割会把每一列分成更多块，纵向切割会把每一行分成更多块。把横、纵切割代价都按降序处理：每次选择当前较大的代价，乘上另一方向当前的块数，然后增加该方向的块数。大代价越早切，被重复计算的次数越少。

## 复杂度

- 时间：O((m+n) log(m+n))
- 空间：O(m+n)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
