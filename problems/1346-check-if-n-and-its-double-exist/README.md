# 1346. Check If N and Its Double Exist

[LeetCode](https://leetcode.com/problems/check-if-n-and-its-double-exist/)

## 思路

用双重循环枚举所有不同的下标 `i`、`j`，检查是否存在 `arr[i] == 2 * arr[j]` 或 `arr[j] == 2 * arr[i]`（等价于前者）。找到即返回 `true`。

## 复杂度

- 时间：O(n²)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
