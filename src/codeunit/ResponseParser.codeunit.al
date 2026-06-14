codeunit 70250002 "Response Parser TPE"
{
    var
        JOResponse: JsonObject;

    procedure GetResponse() Response: Text
    begin
        this.JOResponse.WriteTo(Response);
    end;

    procedure AddGlobalField(FieldName: Text; FieldValue: Text)
    begin
        this.JOResponse.Add(FieldName, FieldValue);
    end;

    procedure AddGlobalField(FieldName: Text; FieldValue: Boolean)
    begin
        this.JOResponse.Add(FieldName, FieldValue);
    end;

    procedure IsAuthenticated(): Boolean
    var
        JTAuthenticated: JsonToken;
    begin
        this.JOResponse.Get('authenticated', JTAuthenticated);
        exit(JTAuthenticated.AsValue().AsBoolean());
    end;
}