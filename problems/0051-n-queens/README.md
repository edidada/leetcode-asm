# 51. N-Queens

[LeetCode](https://leetcode.com/problems/n-queens/)

## 思路

按行回溯：用列标记数组和两条斜线标记数组判冲突，落子后递归下一行，回溯时清标记。找到一个解就把每行的列号存进解表，最后统一按列号生成 `Q`/`.` 的棋盘字符串。

## 复杂度

- 时间 O(n!)，空间 O(n²)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动（固定用例 + 与参考实现对拍）

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。