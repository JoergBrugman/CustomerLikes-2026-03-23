namespace GetUseAcademy.CustomerLikes.Customer;
using Microsoft.Sales.Customer;
using GetUseAcademy.Bookstore.Books.Book;

tableextension 50201 "BSCL Customer" extends Customer
{
    procedure ShowFavoriteBook()
    var
        BSBBook: Record "BSB Book";
    begin
        BSBBook.ShowCard("BSB Favorite Book No.");
    end;
}