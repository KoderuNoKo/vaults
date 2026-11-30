
- Ko convert các dạng biểu diễn (Bin, Oct, Hex,...) sang decimal.
- Dấu newline ở Parser phải được bỏ qua, xử lý NEWLINE ở lexer. *Dấu `NEWLINE` khi cần thiết phải được chuyển và sau đó bắt dưới dạng dấu `SEMI`*
- Lỗi `Unclosed string` ném ra toàn bộ chuỗi bao gồm dấu quote đến `NEWLINE` hoặc `EOF`. Không bao gồm `NEWLINE`, `EOF`
- Kết thúc của các khai báo (biến, hằng, type, hàm, method) và statement đều kết thúc bằng semicolon hay newline.
- Trong Array Literal
	- Khi khai báo kích thước của mảng: `int` literal hoặc `const`
	- Khi truy xuất phần tử của mảng: expression.
- Trong 1 block luôn có statement

### Trả lời: Semicolon at the end of declare statement.


# Lexer

- [x] Thêm toán tử ":="
- [x] FLOAT_LIT với phần  integer part, fractional part  có thể có số 0 ở đầu : 01.e02
- [x] Không chuyển các kiểu INT_LIT khác về số thập phân, ví dụ 0x11 vẫn là 0x11
- [x] Chỉnh lại new line : NEWLINE: '\r'? '\n';







# Parser

- [x] array_literal bên trong sẽ bao gồm các (literal_primitive  | struct_literal) or { list [(literal_primitive  | struct_literal]} và khác null
VD:  
```Go
[3]int{10, 20, 30},  [2][3]int{{1, 2, 3}, {4, 5, 6}}, [2]ID{STRUCT{}}
```

```Go
[2]Kent[{Gay: 'True', Name: 'Khoi'}, {}]
```
VD sai: 
```Go
[1]int{1+1}, [3]int{[3]int[1]}
```

- [x] parameter trong function và methods có thể giống Interface type
VD: func Add(x, y int) 

- [x] Khai báo Struct bên trong có thể có các `MethodDecl`
```go
type Person struct {
    func (p Person) Greet() string {
          return "Hello, " + p.name
    }
}
```

- [x] Khai báo Struct và khai báo Interface  và  list_statement (các block) đều các rỗng

- [ ] newline và SEMICOLON đều tương đương kết thúc mỗi câu lệnh (không phân biệt nưa)
- các statement
- các declared
- các declared trong struct và interface 