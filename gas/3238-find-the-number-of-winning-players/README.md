# 3238. Find the Number of Winning Players（GAS 版）

[LeetCode](https://leetcode.com/problems/find-the-number-of-winning-players/)

## 思路

用一个二维计数表 `cnt[player][color]` 统计每个玩家拿到每种颜色球的数量。
玩家 `i` 获胜的条件是：存在某个颜色，其数量严格大于 `i`。

最后枚举每个玩家及其颜色计数即可。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(pickSize + n * 11)
- 空间：O(n * 11)

## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
