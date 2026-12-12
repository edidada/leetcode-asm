# 1363. Largest Multiple of Three（GAS 版）

[LeetCode](https://leetcode.com/problems/largest-multiple-of-three/)

## 思路

一个数是 3 的倍数当且仅当各位数字之和对 3 取余为 0。

1. 统计 0-9 的出现次数与总和，令 `r = sum % 3`。
2. 若 `r != 0`，为了让剩下的位数尽量多，删的数字越少越好：
   - 先试删一个余数为 `r` 的数字，从 `r, r+3, r+6` 里挑存在的最小者；
   - 若不存在，则删两个余数为 `3-r` 的数字（同样从小往大）。
3. 从 9 到 0 把剩余数字降序拼成字符串，去掉前导零：结果为空返回空串，全为零返回 `"0"`。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n + 10)
- 空间：O(n)
## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
