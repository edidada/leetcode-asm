# 481. Magical String

[LeetCode](https://leetcode.com/problems/magical-string/)

## 思路

序列自描述：第 i 位的数字表示“接下来该值连续出现多少次”。从 `[1]` 开始，交替写入 2 和 1，用读指针遍历已生成的前缀当作计数，最后统计前 n 位中 1 的个数。

## 复杂度

- 时间：O(n)
- 空间：O(n)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。