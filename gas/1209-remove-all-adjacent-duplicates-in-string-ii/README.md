# 1209. Remove All Adjacent Duplicates in String II（GAS 版）

[LeetCode](https://leetcode.com/problems/remove-all-adjacent-duplicates-in-string-ii/)

## 思路

维护一个栈，栈元素是 `(字符, 该字符连续出现次数)`：

- 当前字符与栈顶字符相同 → 计数 +1；计数达到 `k` 就把栈顶整体弹出（相当于删掉这 `k` 个）；
- 不同则压入 `(字符, 1)`。

由于弹出后两边会重新相邻，这个栈天然处理了「连环消除」。最后按栈内容把字符重复对应次数写回原缓冲区并补 `'\0'` 即可，不需要额外分配。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(n)（静态栈）

## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。