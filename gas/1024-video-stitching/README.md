# 1024. Video Stitching（GAS 版）

[LeetCode](https://leetcode.com/problems/video-stitching/)

## 思路

贪心区间覆盖。当前已覆盖到 `cur`，在所有起点 `<= cur` 的片段里挑终点最远的那个，把 `cur` 推到该终点并计一段；如果这一轮没有片段能把 `cur` 往前推，说明中间断了，返回 -1。`cur` 达到 `time` 时结束。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n · 段数)
- 空间：O(1)

## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。