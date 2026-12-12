# 3612. Process String with Special Operations I（GAS 版）

[LeetCode](https://leetcode.com/problems/process-string-with-special-operations-i/)

## 思路

从左到右模拟操作：普通字母追加到结果末尾；`*` 删除最后一个字符（若存在）；`#` 把当前结果复制一份接到末尾；`%` 反转当前结果。所有操作直接在静态缓冲区中完成。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n × L)，L 为结果长度
- 空间：O(L)

## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
