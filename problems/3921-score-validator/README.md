# 3921. Score Validator

[LeetCode](https://leetcode.com/problems/score-validator/)

## 思路

按事件类型分派：`W` 只加计数器并在到 10 时立即结束，`WD`/`NB` 固定 +1，其余单字符事件把字符转成数字累加，最后返回 `[score, counter]`。

## 复杂度

- 时间：O(n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
