# 5. Longest Palindromic Substring

[LeetCode](https://leetcode.com/problems/longest-palindromic-substring/)

## 思路

中心扩展。字符串长度 `n <= 1000`，对每个中心做两次扩散：奇数中心 `(i, i)`、偶数中心 `(i, i+1)`，越界或两侧字符不等即停。扩散结束时有效区间是 `[l+1, r-1]`，长度 `r-l-1`；只有严格更长才更新 `best start / best len`，这样与「最早出现的最长回文」一致。

结果拷贝到 `.bss` 里的 1024 字节静态缓冲并补 `\0`，返回该缓冲地址。

## 复杂度

- 时间：O(n^2)
- 空间：O(1)（另有 1KB 静态输出缓冲）

## 文件

- `solution.s`：GAS / AT&T 语法（System V ABI）实现
- `test.c`：C 测试驱动（含中心扩展参考实现对拍 + 1000 字符最坏用例）

> LeetCode 不直接支持汇编提交，本题在 `linux_gas` 分支以 GAS 重写，逻辑与 NASM 版一致，同样由 CI 的 C 测试程序验证。
