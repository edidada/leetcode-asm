# 1024. Video Stitching

[LeetCode](https://leetcode.com/problems/video-stitching/)

## 思路

贪心区间覆盖。当前已覆盖到 `cur`，在所有起点 `<= cur` 的片段里挑终点最远的那个，把 `cur` 推到该终点并计一段；如果这一轮没有片段能把 `cur` 往前推，说明中间断了，返回 -1。`cur` 达到 `time` 时结束。

## 复杂度

- 时间：O(n · 段数)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。