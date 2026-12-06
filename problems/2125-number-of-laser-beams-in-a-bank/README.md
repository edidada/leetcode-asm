# 2125. Number of Laser Beams in a Bank

[LeetCode](https://leetcode.com/problems/number-of-laser-beams-in-a-bank/)

## 思路

逐行统计 `'1'` 的数量。跳过全为 `'0'` 的行；对每个非空行，用它的数量乘以上一个非空行的数量并累加，然后更新“上一个非空行”。

## 复杂度

- 时间：O(m * n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
