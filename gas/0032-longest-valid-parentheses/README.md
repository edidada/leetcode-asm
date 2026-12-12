# 32. Longest Valid Parentheses

[LeetCode](https://leetcode.com/problems/longest-valid-parentheses/)

## 思路

栈存下标，初始压入哨兵 `-1`：

- 遇 `'('` 压入当前下标；
- 遇 `')'` 先弹栈；若弹空说明这个 `')'` 无法匹配，把当前下标压回去当作新的分界；否则合法长度就是 `i - stk[top-1]`，用它更新答案。

栈开在 `.bss`（32768 个 dword），`n <= 30000` 时足够：栈深最多 `n+1`。

## 复杂度

- 时间：O(n)
- 空间：O(n) 静态栈

## 文件

- `solution.s`：GAS / AT&T 语法（System V ABI）实现
- `test.c`：C 测试驱动（官方样例 + 30000 字符最坏用例 + 2000 组随机对拍）

> LeetCode 不直接支持汇编提交，本题在 `linux_gas` 分支以 GAS 重写，逻辑与 NASM 版一致，同样由 CI 的 C 测试程序验证。
