# 12. Integer to Roman

[LeetCode](https://leetcode.com/problems/integer-to-roman/)

## 思路

13 个「数值-符号」对按数值降序排列（含 900/400/90/40/9/4 这类减法形式），依次贪心：只要剩余值不小于当前数值就减去它，并把对应符号追加到输出，直到遍历完表。

符号表里 1 字符与 2 字符混排，用 `ro_len` 区分，方便汇编里按固定 2 字节步长寻址。

## 复杂度

- 时间：O(1)（13 项表，最多 15 个字符输出）
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动（1..3999 与 C 参考实现全量对拍）

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
