program Test;

procedure Nop;
//        ^^^ !@asm
asm
  mov eax, 1
//    ^^^ @asm
end;

begin
end.
