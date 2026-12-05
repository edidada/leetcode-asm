# 2078. Two Furthest Houses With Different Colors

[LeetCode](https://leetcode.com/problems/two-furthest-houses-with-different-colors/)

## 思路

最远的两个不同颜色房子中，至少有一个是端点。因此：
1. 以最后一个房子的颜色为基准，从左往右找第一个不同色的房子，距离为 `n-1-i`；
2. 以第一个房子的颜色为基准，从右往左找第一个不同色的房子，距离为 `j`。

两者取最大即可。

## 复杂度

- 时间：O(n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
