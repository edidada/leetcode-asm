# 1518. Water Bottles

[LeetCode](https://leetcode.com/problems/water-bottles/)

## 思路

维护当前手里的瓶数：每喝掉 `numExchange` 瓶就能换一瓶新的。循环用「当前瓶数 / numExchange」得到新换的瓶数，余数作为剩余空瓶，与新瓶数相加继续兑换，直到不够换为止。

## 复杂度

- 时间：O(log n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
