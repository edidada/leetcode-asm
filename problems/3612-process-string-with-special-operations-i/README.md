# 3612. Process String with Special Operations I

[LeetCode](https://leetcode.com/problems/process-string-with-special-operations-i/)

## 思路

从左到右模拟操作：普通字母追加到结果末尾；`*` 删除最后一个字符（若存在）；`#` 把当前结果复制一份接到末尾；`%` 反转当前结果。所有操作直接在静态缓冲区中完成。

## 复杂度

- 时间：O(n × L)，L 为结果长度
- 空间：O(L)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
