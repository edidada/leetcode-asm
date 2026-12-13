# 800. Similar RGB Color

[LeetCode](https://leetcode.com/problems/similar-rgb-color/)

## 思路

相似色是每个字节形如 `0xXX` 的颜色值。对每个字节 `v`，取最接近的 17 的倍数：`q = (v+8)/17`（夹到 0..15），输出两次十六进制位 `q` 即可。

## 复杂度

- 时间 O(1)，空间 O(1)

## 文件

- `solution.asm` / `solution.s`：NASM / GAS 实现
- `test.c`：C 测试驱动（固定用例）

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
