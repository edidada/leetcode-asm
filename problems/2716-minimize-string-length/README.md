# 2716. Minimize String Length

[LeetCode](https://leetcode.com/problems/minimize-string-length/)

## 思路

经过任意次删除后，每种字符最多只能保留一个，因此答案就是字符串中不同字符的种类数。用 256 字节的布尔数组去重计数。

## 复杂度

- 时间：O(n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
