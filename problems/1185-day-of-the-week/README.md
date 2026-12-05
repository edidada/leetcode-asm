# 1185. Day of the Week

[LeetCode](https://leetcode.com/problems/day-of-the-week/)

## 思路

用 Zeller 同余公式计算星期几：把 1、2 月视为上一年的 13、14 月，求出 `J = year / 100`、`K = year % 100`，再计算 `h = (q + 13(m+1)/5 + K + K/4 + J/4 + 5J) mod 7`。`h = 0` 对应星期六。结果复制到静态字符串缓冲区返回。

## 复杂度

- 时间：O(1)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
