# 2090. K Radius Subarray Averages

[LeetCode](https://leetcode.com/problems/k-radius-subarray-averages/)

## 思路

先全部置 `-1`。若 `2k+1 <= n`，维护长度为 `2k+1` 的滑动窗口和，对每个合法中心 `i`（`k <= i < n-k`）写入 `sum / (2k+1)`。窗口和用 64 位，避免溢出；除法向零截断。

## 复杂度

- 时间：O(n)
- 空间：O(n)（返回数组）

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
