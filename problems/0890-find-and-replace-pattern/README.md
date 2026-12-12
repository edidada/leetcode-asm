# 890. Find and Replace Pattern

[LeetCode](https://leetcode.com/problems/find-and-replace-pattern/)

## 思路

对每个单词与 pattern 逐字符建立双向映射：`word→pattern` 与 `pattern→word` 都不能出现冲突；长度不一致直接淘汰。

## 复杂度

- 时间：O(总字符数 + 256·单词数)
- 空间：O(1)（映射表固定 256）

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
