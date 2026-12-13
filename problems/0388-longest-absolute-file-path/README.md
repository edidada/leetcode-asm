# 388. Longest Absolute File Path

[LeetCode](https://leetcode.com/problems/longest-absolute-file-path/)

## 思路

逐行扫描，制表符个数即目录深度。数组 `len[d]` 保存到该深度为止的累计长度（含分隔斜杠）；文件名含 `.` 时用 `len[d] + 名字长度` 更新答案。

## 复杂度

- 时间：O(n)
- 空间：O(d)，d 为最大深度

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。