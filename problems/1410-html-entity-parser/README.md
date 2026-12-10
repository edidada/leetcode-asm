# 1410. HTML Entity Parser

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

## 复杂度

- 时间：O(n)
- 空间：O(n)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
