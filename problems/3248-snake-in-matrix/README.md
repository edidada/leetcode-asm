# 3248. Snake in Matrix

[LeetCode](https://leetcode.com/problems/snake-in-matrix/)

## 思路

蛇从矩阵左上角 `(0,0)` 出发，按命令逐个移动：

- `DOWN`：行加一；
- `UP`：行减一；
- `RIGHT`：列加一；
- `LEFT`：列减一。

最后返回 `row * n + col`。

## 复杂度

- 时间：O(commandsSize)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
