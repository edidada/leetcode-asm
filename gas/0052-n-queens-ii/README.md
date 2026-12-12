# 52. N-Queens II

[LeetCode](https://leetcode.com/problems/n-queens-ii/)

## 思路

按行放置，逐列检查与已放各行是否同列或同斜线（行差等于列差）；放满 n 行就计数 +1，不需要构造棋盘。

## 复杂度

- 时间 O(n!)，空间 O(n)

## 文件

- `solution.s`：GAS / AT&T 语法（System V ABI）实现
- `test.c`：C 测试驱动（固定用例 + 与参考实现对拍）

> LeetCode 不直接支持汇编提交，本题在 `linux_gas` 分支以 GAS 重写，逻辑与 NASM 版一致，同样由 CI 的 C 测试程序验证。
