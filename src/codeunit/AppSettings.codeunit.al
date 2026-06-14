codeunit 70250003 "App Settings TPE"
{
    procedure GetUnAuthenticatedSettings(ResponseParser: Codeunit "Response Parser TPE")
    begin
        ResponseParser.AddGlobalField('setting1', 'value1');
        ResponseParser.AddGlobalField('setting2', 'value2');
    end;

    procedure GlobalSettings(ResponseParser: Codeunit "Response Parser TPE")
    begin
        ResponseParser.AddGlobalField('globalSetting1', 'globalValue1');
        ResponseParser.AddGlobalField('globalSetting2', 'globalValue2');
    end;
}