namespace GetUseAcademy.CustomerLikes.Books.Interfaces;

using GetUseAcademy.Bookstore.Books.Interfaces;

codeunit 50200 "BSCL Book Type eBook Impl." implements "BSB Book Type Process"
{
    procedure StartDeployBook()
    begin
        Message('Bereitstellung E-Book auf Kundenportal');
    end;

    procedure StartDeliverBook()
    begin
        Message('Download-Mail an Kunden senden');
    end;
}