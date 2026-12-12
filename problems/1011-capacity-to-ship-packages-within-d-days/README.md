# 1011. Capacity To Ship Packages Within D Days

[LeetCode](https://leetcode.com/problems/capacity-to-ship-packages-within-d-days/)

## 思路

载重越大所需天数越少，具有单调性，可以二分答案。下界取最大单件重量，上界取全部重量之和。判定时按顺序贪心装船：累计超过当前载重就开新的一天。

## 复杂度

- 时间：O(n log(sum))
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。