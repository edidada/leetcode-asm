# 2105. Watering Plants II

[LeetCode](https://leetcode.com/problems/watering-plants-ii/)

## 思路

A 从左端、B 从右端同时浇水，用双指针模拟。每次各自检查剩余水量，不够就重新装满并计数。当两人相遇（`i == j`）时，由当前剩余水量较多的人尝试浇这株植物，不够再计数一次。

## 复杂度

- 时间：O(n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
