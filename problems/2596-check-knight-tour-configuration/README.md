# 2596. Check Knight Tour Configuration

[LeetCode](https://leetcode.com/problems/check-knight-tour-configuration/)

## 思路

先遍历棋盘，记录每个编号所在的行和列。然后从编号 1 开始，依次检查每个编号与
前一个编号的位置差是否为 `(1,2)` 或 `(2,1)`。编号 0 必须位于左上角。

## 复杂度

- 时间：O(n²)
- 空间：O(n²)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
