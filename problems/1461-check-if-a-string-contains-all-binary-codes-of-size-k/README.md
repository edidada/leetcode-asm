# 1461. Check If a String Contains All Binary Codes of Size K

[LeetCode](https://leetcode.com/problems/check-if-a-string-contains-all-binary-codes-of-size-k/)

## 思路

长度为 k 的二进制串一共只有 2^k 个。枚举 `s` 中每个长度为 k 的窗口，把窗口按二进制解释为整数并标记；若最终不同标记数等于 2^k，则包含全部编码。窗口数不足 2^k 时可直接返回 false。

## 复杂度

- 时间：O(n·k)
- 空间：O(2^k)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
