codeunit 70250000 "App Web Service TPE"
{
    var
        AppWebServiceHandlers: Codeunit "App Web Service Handlers TPE";
        AppAuthenticationMgmt: Codeunit "App Authentication Mgmt. TPE";

    procedure HandleBCRequest(Request: Text) Response: Text
    var
        ResponseParser: Codeunit "Response Parser TPE";
        RequestParser: Codeunit "Request Parser TPE";
        Handled: boolean;
    begin
        Response := '';
        Handled := false;

        RequestParser.SetRequest(Request);

        this.AppWebServiceHandlers.UnAuthenticatedHandlers(RequestParser, ResponseParser, Handled);

        this.AppAuthenticationMgmt.CheckAuthentication(RequestParser, ResponseParser, Handled);

        this.AppWebServiceHandlers.GlobalHandlers(RequestParser, ResponseParser, Handled);

        this.AppWebServiceHandlers.HandleRequest(RequestParser, ResponseParser);

        exit(ResponseParser.GetResponse());
    end;
}