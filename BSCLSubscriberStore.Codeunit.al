namespace GetUseAcademy.CustomerLikes;

using GetUseAcademy.Bookstore.Books.Book;
using Microsoft.Sales.Customer;

codeunit 50201 "BSCL Subscriber Store"
{
    var
        OnBeforeDeleteBookErr: Label 'You are not allowed to delete %1 %2 because it is liked by one or more customer(s)';

    [EventSubscriber(ObjectType::Table, Database::"BSB Book", OnBeforeOnDelete, '', false, false)]
    local procedure "BSB Book_OnBeforeOnDelete"(var Rec: Record "BSB Book"; var xRec: Record "BSB Book"; var IsHandled: Boolean)
    var
        Customer: Record Customer;
    begin
        Customer.SetCurrentKey("BSB Favorite Book No.");
        Customer.SetRange("BSB Favorite Book No.", Rec."No.");
        if not Customer.IsEmpty then
            Error(OnBeforeDeleteBookErr, Rec.TableCaption, Rec."No.");
        IsHandled := true;
    end;

    // [EventSubscriber(ObjectType::Table, Database::Customer, OnAfterValidateEvent, "BSB Favorite Book No.", true, true)]
    // local procedure CustOnAfterValidateFavoriteBookNo(var Rec: Record Customer; var xRec: Record Customer)
    // begin
    //     if Rec."BSB Favorite Book No." <> xRec."BSB Favorite Book No." then
    //         Rec.Modify()
    // end;


}