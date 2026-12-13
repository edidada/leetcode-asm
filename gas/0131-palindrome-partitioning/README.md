# 131. Palindrome Partitioning

回溯枚举所有回文前缀切分。p131_dfs(start) 从 start 起尝试每个 end，若 s[start..end] 回文就把这段写入当前路径并下探；到串尾时把整条路径拷进结果数组。

- 静态 BSS：路径字符块 rows（每行 272 字节，远大于 16 字符上限）、每行长度 cols、结果指针 ptrs、字符串池 strs。
- 回文判定只比较字节，长度 1 恒真，长度 2 只比两个字节。
- 结果按「路径指针 + 长度」登记，最后统一写 returnSize / returnColumnSizes。
- 复杂度：最坏 O(n·2^n)，n ≤ 16。
