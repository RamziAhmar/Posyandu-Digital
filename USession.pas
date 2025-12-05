unit USession;

interface

type
  TUserSession = record
    LoggedIn: Boolean;
    IdUser: Integer;
    Username: string;
    Role: string; // 'admin' / 'petugas'
  end;

var
  Session: TUserSession;

procedure ClearSession;

implementation

procedure ClearSession;
begin
  Session.LoggedIn := False;
  Session.IdUser := 0;
  Session.Username := '';
  Session.Role := '';
end;

initialization
  ClearSession;

end.

