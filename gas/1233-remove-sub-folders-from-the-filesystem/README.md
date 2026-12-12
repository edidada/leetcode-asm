# 1233. Remove Sub-Folders from the Filesystem（GAS 版）

[LeetCode](https://leetcode.com/problems/remove-sub-folders-from-the-filesystem/)

## 思路

按字典序排序后，父目录一定紧挨在所有子目录之前。顺序扫描并只保留「不被上一个保留项作为前缀」的字符串：

若 `prev` 是当前串 `s` 的前缀且 `s[len(prev)] == '/'`，则 `s` 是 `prev` 的子目录，跳过；否则保留并令 `prev = s`。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n log n · L)，L 为路径长度
- 空间：O(n)
## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
