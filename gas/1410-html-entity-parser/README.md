# 1410. HTML Entity Parser（GAS 版）

[LeetCode](https://leetcode.com/problems/html-entity-parser/)

## 思路

原题要求把 6 种 HTML 实体转换成对应字符：

| 实体 | 字符 |
| --- | --- |
| `&quot;` | `"` |
| `&apos;` | `'` |
| `&amp;` | `&` |
| `&gt;` | `>` |
| `&lt;` | `<` |
| `&frasl;` | `/` |

一次扫描：遇到 `&` 就按优先级依次比对这几条模式（先比 4 字节的固定片段，再补 `;` 等收尾字节），命中就输出替换字符并跳过实体长度；没命中就把 `&` 原样输出。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(n)

## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
