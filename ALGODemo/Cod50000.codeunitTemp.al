codeunit 50000 "BC30 Unsupported Code Test"
{
    procedure TestBC30BreakingAndObsoleteItems()
    var
        // 1. Legacy No. Series tables (ObsoleteState = Pending, replaced by "No. Series Line")
        // ObsoleteNoSeriesSales: Record "No. Series Line Sales";
        // ObsoleteNoSeriesPurch: Record "No. Series Line Purchase";

        // 2. Legacy No. Series Installer codeunit (ObsoleteState = Pending in 28.0)
        NoSeriesInstaller: Codeunit "No. Series Installer";

        // 3. Legacy NoSeriesManagement & BOM methods (ObsoleteState = Pending, removed in v30 cleanup)
        NoSeriesMgt: Codeunit "No. Series";
        CalcBOMTree: Codeunit "Calculate BOM Tree";
        Item: Record Item;
        NextNo: Code[20];
    begin
        // Triggers AL0432 on current BC, breaks/fails on BC 30 when removed
        // NextNo := NoSeriesMgt.IncrementNoText('BC30-001', 1);

        if Item.FindFirst() then;
        // CalcBOMTree.GenerateTreeForItems(Item, WorkDate(), 1);
    end;

    procedure TestBC30UnsupportedODataPage()
    var
        TenantWebService: Record "Tenant Web Service";
    begin
        // BC 30 removes support for exposing any Microsoft-authored page as an OData endpoint [1.2.6]
        TenantWebService.Init();
        TenantWebService."Object Type" := TenantWebService."Object Type"::Page;
        TenantWebService."Object ID" := Page::"Customer Card";
        TenantWebService."Service Name" := 'BC30InvalidODataEndpoint';
        TenantWebService.Published := true;
        TenantWebService.Insert(true);
    end;
}