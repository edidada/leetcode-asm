# 1105. Filling Bookcase Shelves（GAS 版）

[LeetCode](https://leetcode.com/problems/filling-bookcase-shelves/)

## 思路

`dp[i]` 表示摆好前 `i` 本书的最小总高度，`dp[0] = 0`。

对每个 `i`，从后往前枚举最后一层的起始书 `j`：

- 累加厚度，一旦超过 `shelfWidth` 就停止扩展（再往前一定放不下）；
- 同时维护这一层的最大高度 `h`；
- 用 `dp[j] + h` 更新 `dp[i]`。

顺序是固定的，所以每层只能是连续的一段书，这个 DP 覆盖了所有合法摆法。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n²)
- 空间：O(n)

## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。