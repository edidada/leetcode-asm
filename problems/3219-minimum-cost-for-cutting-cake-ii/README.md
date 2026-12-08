# 3219. Minimum Cost for Cutting Cake II

[LeetCode](https://leetcode.com/problems/minimum-cost-for-cutting-cake-ii/)

## 思路

与 3218 相同的降序贪心：横、纵切割代价从大到小处理，每次选择较大的代价，乘以另一方向当前的块数，再增加该方向块数。由于切割代价和块数都可能很大，总代价用 64 位整数累加。

## 复杂度

- 时间：O((m+n) log(m+n))
- 空间：O(m+n)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
