# 127. Word Ladder

- 语言：NASM / GAS（AT&T），System V AMD64 ABI
- 思路：BFS 按层扩展，每层扫描未访问词，判断与当前词是否只差一个字母；第一次到达 `endWord` 的层号即答案。
- 复杂度：时间 O(层数 × n × L)，空间 O(n)。

## 测试

- 经典 `hit -> cog` 用例，期望 5；删掉 `cog` 后期望 0。
- 三个单词的短链，期望 2。