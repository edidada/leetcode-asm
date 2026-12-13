# 492. Construct the Rectangle

[LeetCode](https://leetcode.com/problems/construct-the-rectangle/)

## 思路

从 floor(sqrt(area)) 开始向下找第一个整除 area 的 w 作为宽度，长度 area/w，保证长不小于宽。

## 复杂度

- 时间 O(sqrt(area))，空间 O(1)

## 文件

- `solution.asm` / `solution.s`：NASM / GAS 实现
- `test.c`：C 测试驱动（固定用例）

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
