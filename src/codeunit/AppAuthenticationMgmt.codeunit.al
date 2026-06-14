codeunit 70250005 "App Authentication Mgmt. TPE"
{
    internal procedure CheckAuthentication(RequestParser: Codeunit "Request Parser TPE"; ResponseParser: Codeunit "Response Parser TPE"; HandledStatus: boolean)
    begin
        if HandledStatus then;
        //Dont' Error;
    end;
}