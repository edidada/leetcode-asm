# 3809. Best Reachable Tower

[LeetCode](https://leetcode.com/problems/best-reachable-tower/)

## 思路

逐个塔算曼哈顿距离，`> radius` 直接跳过；可达时先比 `q`，再比 `x`、`y` 的字典序更新最优坐标，无解输出 `{-1, -1}`。

## 复杂度

- 时间：O(n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
