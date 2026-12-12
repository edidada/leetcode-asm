# 3412. Find Mirror Score of a String（GAS 版）

[LeetCode](https://leetcode.com/problems/find-mirror-score-of-a-string/)

## 思路

字母 `c` 的镜像是 `'a' + 'z' - c`。从左到右扫描，为每个字母维护一个
「尚未匹配的位置栈」：

- 若当前字母的镜像字母栈非空，弹出最近的未匹配位置 `j`，得分加上 `i - j`；
- 否则把当前位置压入当前字母的栈。

栈用单链表实现：`top[26]` 保存每个字母的栈顶下标，`prev[i]` 保存同字母栈中
`i` 下面的位置，这样只需要 O(n) 空间。得分用 64 位整数累加。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(n)

## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
