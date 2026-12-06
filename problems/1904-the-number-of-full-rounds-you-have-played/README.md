# 1904. The Number of Full Rounds You Have Played

[LeetCode](https://leetcode.com/problems/the-number-of-full-rounds-you-have-played/)

## 思路

把 `HH:MM` 解析为当天的分钟数。如果登出时间早于登录时间，说明跨过了午夜，
给登出时间加上 24 小时。

一局游戏必须完整落在 15 分钟的刻度区间内，因此：

- 登录时间向上取整到下一个 15 分钟刻度；
- 登出时间向下取整到当前 15 分钟刻度。

两者之差除以 15 就是完整回合数。若取整后登出不晚于登录，则为 0。

## 复杂度

- 时间：O(1)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
