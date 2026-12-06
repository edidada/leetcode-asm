# 2079. Watering Plants

[LeetCode](https://leetcode.com/problems/watering-plants/)

## 思路

从左到右浇水。当前水量够就继续；不够就先走回河边（`i` 步），装满后再走回当前植物（`i` 步），然后浇水和前进。

## 复杂度

- 时间：O(n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
