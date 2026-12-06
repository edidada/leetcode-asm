# 1544. Make The String Great

[LeetCode](https://leetcode.com/problems/make-the-string-great/)

## 思路

用栈保存结果。遍历输入字符，若当前字符与栈顶字符是同一个字母且大小写相反，则弹出栈顶；否则把当前字符压栈。最后栈中的内容就是答案。

## 复杂度

- 时间：O(n)
- 空间：O(n)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
