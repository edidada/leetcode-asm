# 2390. Removing Stars From a String

[LeetCode](https://leetcode.com/problems/removing-stars-from-a-string/)

## 思路

星号总是删除它左边最近的、尚未删除的字符，这正好是栈的行为：

- 遇到普通字符：入栈；
- 遇到 `'*'`：弹出栈顶。

扫描结束后栈中的字符就是答案，按顺序写入静态缓冲区。

## 复杂度

- 时间：O(n)
- 空间：O(n)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
