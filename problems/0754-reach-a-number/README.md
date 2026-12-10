# 754. Reach a Number

[LeetCode](https://leetcode.com/problems/reach-a-number/)

## 思路

第 k 步走完后累计位移为 1+2+...+k；只要这个和 >= |target| 且与 |target| 同奇偶，就能通过把某一步反向把多出来的距离消成 0，于是递增 k 直到满足条件即可。

## 复杂度

- 时间：O(sqrt(target))
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
