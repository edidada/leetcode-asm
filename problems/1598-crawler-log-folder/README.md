# 1598. Crawler Log Folder

[LeetCode](https://leetcode.com/problems/crawler-log-folder/)

## 思路

维护一个表示当前目录深度的计数器：普通文件夹操作深度加一，`"../"` 在深度大于 0 时减一，`"./"` 保持不变。最终深度即为回到主文件夹所需的最少操作数。

## 复杂度

- 时间：O(n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
