codeunit 70250001 "Request Parser TPE"
{
    var
        Request: Text;

    procedure SetRequest(pRequest: Text)
    begin
        this.Request := pRequest;
    end;

    procedure GetFunctionName(): Text
    begin
        // Implementation to parse the request and return the function name
        exit(lowercase(Request)); // Placeholder implementation
    end;
}