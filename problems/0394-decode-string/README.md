# 394. Decode String

[LeetCode](https://leetcode.com/problems/decode-string/)

## 思路

递归下降解析：遇到数字先读出 k，跳过 `[`，递归解析括号内片段，再把该片段在输出缓冲区尾部重复追加 k-1 次；遇到字母直接写入，遇到 `]` 或串尾返回上一层。递归深度受括号层数限制，输出写入固定大小的静态缓冲区。

## 复杂度

- 时间：O(输出长度)
- 空间：O(输出长度) 静态缓冲 + O(嵌套深度) 递归栈

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。