codeunit 70250004 "App Web Service Handlers TPE"
{
    var
        AppSettings: Codeunit "App Settings TPE";

    internal procedure UnAuthenticatedHandlers(RequestParser: Codeunit "Request Parser TPE"; ResponseParser: Codeunit "Response Parser TPE"; var Handled: boolean)
    begin
        case RequestParser.GetFunctionName() of
            lowercase('HealthCheck'):
                begin
                    ResponseParser.AddGlobalField('status', true);
                    Handled := true;
                end;
            lowercase('Settings'):
                begin
                    AppSettings.GetUnAuthenticatedSettings(ResponseParser);
                    Handled := true;
                end;
        end;
    end;

    internal procedure GlobalHandlers(RequestParser: Codeunit "Request Parser TPE"; ResponseParser: Codeunit "Response Parser TPE"; var Handled: boolean)
    begin
        if not ResponseParser.IsAuthenticated() then
            exit;

        case RequestParser.GetFunctionName() of
            lowercase('GlobalSettings'):
                begin
                    AppSettings.GlobalSettings(ResponseParser);
                    Handled := true;
                end;
        end;
    end;

    internal procedure HandleRequest(RequestParser: Codeunit "Request Parser TPE"; ResponseParser: Codeunit "Response Parser TPE")
    begin
        if not ResponseParser.IsAuthenticated() then
            exit;
        // Implementation of request handling based on source type and number
    end;
}