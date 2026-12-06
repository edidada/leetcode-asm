# 1423. Maximum Points You Can Obtain from Cards

[LeetCode](https://leetcode.com/problems/maximum-points-you-can-obtain-from-cards/)

## 思路

先计算前 k 张卡牌之和，然后每次从左边移出一张、从右边加入一张，
枚举所有长度为 k 的“两端窗口”，取其中最大值。

## 复杂度

- 时间：O(k)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
