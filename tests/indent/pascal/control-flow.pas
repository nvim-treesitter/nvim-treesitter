program Test;

procedure Add(A: Integer);
begin
  if A > 1 then
  begin
    WriteLn(A);
  end;
  for I := 0 to 3 do
    WriteLn(I);
  if A > 1 then
    WriteLn(A)
  else if A < 0 then
  begin
    WriteLn(I);
  end
  else
    WriteLn(1);
  repeat
    I := 1;
  until I > 0;
  try
    WriteLn(I);
  finally
    WriteLn(
      1,
      2
    );
  end;
  case A of
    1: I := 1;
  else
    I := 2;
  end;
end;

begin
  Add(1);
end.
