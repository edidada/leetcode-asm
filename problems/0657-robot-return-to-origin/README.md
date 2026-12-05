# 657. Robot Return to Origin

[LeetCode](https://leetcode.com/problems/robot-return-to-origin/)

## 思路

统计水平和垂直位移，最终都为 0 则回到原点。

## 复杂度

- 时间：O(n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
