tableextension 50000 "customer Ext" extends Customer
{
    fields
    {
        field(50000; "Test Field"; Text[100])
        {
            Caption = 'Test Field';
            DataClassification = ToBeClassified;
        }
    }
}
