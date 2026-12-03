.386
.model flat, stdcall
.code
start:
  mov ax, 2  ; ax = FF88h
  mov bx, 3  ; bx = FF81h
  mov cx, -6  ; cx = 
  add ax, bx  ; ax = FF09h = -247  O=0  S=1 <- верно!
  add ax, cx  ;
  ret
end start